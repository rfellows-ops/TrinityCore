/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "Creature.h"
#include "Group.h"
#include "InstanceScript.h"
#include "LFG.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "ScriptMgr.h"
#include "SpellDefines.h"
#include "darkmaul_citadel.h"

enum DarkmaulCompanionSpells
{
    SPELL_TAUNT             = 355,
    SPELL_HEALING_WAVE      = 11986,
    SPELL_LIGHTNING_BOLT    = 20824
};

static constexpr float COMPANION_MAX_DISTANCE   = 50.0f;
static constexpr float COMPANION_TAUNT_RANGE    = 30.0f;
static constexpr float COMPANION_CAST_RANGE     = 25.0f;

// Follows a player through the dungeon and fights whatever that player fights. Never pulls and never dies.
struct npc_darkmaul_companion : public ScriptedAI
{
    npc_darkmaul_companion(Creature* creature, float followAngle) : ScriptedAI(creature), _followAngle(followAngle), _updateTimer(0ms)
    {
        me->SetReactState(REACT_DEFENSIVE);
    }

    void IsSummonedBy(WorldObject* summoner) override
    {
        if (Player* player = summoner->ToPlayer())
            SetLeader(player);
    }

    void EnterEvadeMode(EvadeReason /*why*/) override
    {
        me->CombatStop(true);
        if (IsEngaged())
            EngagementOver();

        me->SetFullHealth();
        Follow();
    }

    // damage done by an npc must not cost the players their loot
    void DamageDealt(Unit* victim, uint32& damage, DamageEffectType /*damageType*/) override
    {
        if (Creature* creature = victim->ToCreature())
            creature->LowerPlayerDamageReq(damage);
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (damage >= me->GetHealth())
            damage = me->GetHealth() - 1;
    }

    void UpdateAI(uint32 diff) override
    {
        _updateTimer -= Milliseconds(diff);
        if (_updateTimer <= 0ms)
        {
            _updateTimer = 500ms;
            UpdateLeader();
        }

        if (!UpdateVictim())
            return;

        if (Player* leader = GetLeader())
            UpdateCombat(leader, diff);
    }

protected:
    virtual void UpdateCombat(Player* leader, uint32 diff) = 0;

    Player* GetLeader() const { return ObjectAccessor::GetPlayer(*me, _leaderGUID); }

    static bool HasRole(Player const* player, uint8 role)
    {
        Group const* group = player->GetGroup();
        return group && group->isLFGGroup() && (group->GetLfgRoles(player->GetGUID()) & role) != 0;
    }

private:
    void SetLeader(Player* player)
    {
        _leaderGUID = player->GetGUID();
        me->SetFaction(player->GetFaction());
        Follow();
    }

    void Follow()
    {
        Player* leader = GetLeader();
        if (!leader)
            return;

        me->SetWalk(false);
        me->GetMotionMaster()->Clear();
        me->GetMotionMaster()->MoveFollow(leader, 2.5f, ChaseAngle(_followAngle));
    }

    void UpdateLeader()
    {
        Player* leader = GetLeader();
        if (!leader)
        {
            // the leader left the dungeon, go on with someone else
            for (MapReference const& ref : me->GetMap()->GetPlayers())
            {
                if (Player* player = ref.GetSource(); player && player->IsInWorld())
                {
                    SetLeader(player);
                    break;
                }
            }
            return;
        }

        if (!leader->IsAlive())
        {
            // do not keep the enemies busy forever
            if (me->IsInCombat())
                EnterEvadeMode(EvadeReason::Other);
            return;
        }

        if (!me->IsWithinDistInMap(leader, COMPANION_MAX_DISTANCE))
        {
            if (leader->IsFalling())
                return;

            EnterEvadeMode(EvadeReason::Other);
            me->NearTeleportTo(leader->GetPosition());
            return;
        }

        if (!me->GetVictim() && leader->IsInCombat())
            if (Unit* target = SelectLeaderTarget(leader))
            {
                me->EngageWithTarget(target);
                AttackStart(target);
            }
    }

    Unit* SelectLeaderTarget(Player const* leader) const
    {
        auto isValid = [&](Unit const* target)
        {
            return target && target->IsCreature() && target->IsAlive() && target->IsInCombatWith(leader) && me->IsValidAttackTarget(target);
        };

        if (Unit* victim = leader->GetVictim(); isValid(victim))
            return victim;

        for (Unit* attacker : leader->getAttackers())
            if (isValid(attacker))
                return attacker;

        return nullptr;
    }

    ObjectGuid _leaderGUID;
    float _followAngle;
    Milliseconds _updateTimer;
};

// 167663 - Warlord Breka Grimaxe, the tank
struct npc_darkmaul_breka_grimaxe : public npc_darkmaul_companion
{
    npc_darkmaul_breka_grimaxe(Creature* creature) : npc_darkmaul_companion(creature, float(M_PI) * 0.75f), _tauntTimer(2s) { }

protected:
    void UpdateCombat(Player* leader, uint32 diff) override
    {
        _tauntTimer -= Milliseconds(diff);
        if (_tauntTimer > 0ms || HasRole(leader, lfg::PLAYER_ROLE_TANK))
            return;

        for (Unit* attacker : leader->getAttackers())
        {
            if (!attacker->IsCreature() || !me->IsWithinDistInMap(attacker, COMPANION_TAUNT_RANGE) || !me->IsValidAttackTarget(attacker))
                continue;

            me->CastSpell(attacker, SPELL_TAUNT, TRIGGERED_FULL_MASK);
            _tauntTimer = 6s;
            break;
        }
    }

private:
    Milliseconds _tauntTimer;
};

// 167664 - Shuja Grimaxe, the healer
struct npc_darkmaul_shuja_grimaxe : public npc_darkmaul_companion
{
    npc_darkmaul_shuja_grimaxe(Creature* creature) : npc_darkmaul_companion(creature, float(M_PI) * 1.25f) { }

    void AttackStart(Unit* who) override
    {
        AttackStartCaster(who, COMPANION_CAST_RANGE);
    }

protected:
    void UpdateCombat(Player* leader, uint32 /*diff*/) override
    {
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        Unit* injured = leader;
        if (InstanceScript* instance = me->GetInstanceScript())
            if (Creature* breka = instance->GetCreature(DATA_BREKA))
                if (breka->GetHealthPct() < injured->GetHealthPct())
                    injured = breka;

        if (injured->HealthBelowPct(70) && me->IsWithinDistInMap(injured, 40.0f) && me->IsWithinLOSInMap(injured))
        {
            me->CastSpell(injured, SPELL_HEALING_WAVE, CastSpellExtraArgs(TRIGGERED_IGNORE_POWER_COST).AddSpellBP0(int32(injured->CountPctFromMaxHealth(30))));
            return;
        }

        if (Unit* victim = me->GetVictim(); victim && me->IsWithinDistInMap(victim, 35.0f) && me->IsWithinLOSInMap(victim))
            me->CastSpell(victim, SPELL_LIGHTNING_BOLT, CastSpellExtraArgs(TRIGGERED_IGNORE_POWER_COST).AddSpellBP0(int32(me->CountPctFromMaxHealth(2))));
    }
};

void AddSC_npc_darkmaul_companions()
{
    RegisterDarkmaulCitadelCreatureAI(npc_darkmaul_breka_grimaxe);
    RegisterDarkmaulCitadelCreatureAI(npc_darkmaul_shuja_grimaxe);
}
