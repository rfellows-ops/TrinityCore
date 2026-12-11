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
#include "InstanceScript.h"
#include "Player.h"
#include "ScriptedCreature.h"
#include "ScriptMgr.h"
#include "SpellDefines.h"
#include "darkmaul_citadel.h"

enum DarkmaulKalecgosSpells
{
    SPELL_SHADOW_BREATH = 305515
};

enum DarkmaulKalecgosEvents
{
    EVENT_SHADOW_BREATH = 1
};

static constexpr float RITUAL_RANGE = 40.0f;

// 156501 - Kalecgos
struct boss_kalecgos_darkmaul : public BossAI
{
    boss_kalecgos_darkmaul(Creature* creature) : BossAI(creature, DATA_RAVNYR), _playerCheckTimer(1s), _awake(false), _defeated(false)
    {
        me->SetReactState(REACT_PASSIVE);
    }

    void JustAppeared() override
    {
        BossAI::JustAppeared();

        // already freed in this instance
        if (instance->GetBossState(DATA_RAVNYR) == DONE)
            me->DespawnOrUnsummon(0s, 168h);
    }

    // Kalecgos turns on the players as soon as they reach Gor'groth
    void FinishRitual()
    {
        _awake = true;

        me->SetAIAnimKitId(0);
        me->SetUninteractible(false);
        me->SetImmuneToPC(false);
        me->SetReactState(REACT_AGGRESSIVE);
        DoZoneInCombat();
    }

    // Gor'groth does not survive losing control over Kalecgos, his corpse holds the loot
    void KillGorgroth()
    {
        Creature* gorgroth = instance->GetCreature(DATA_GORGROTH);
        if (!gorgroth || !gorgroth->IsAlive())
            return;

        Player* killer = nullptr;
        instance->instance->DoOnPlayers([&](Player* player)
        {
            gorgroth->SetTappedBy(player);
            killer = player;
        });

        if (!killer)
            return;

        gorgroth->LowerPlayerDamageReq(gorgroth->GetMaxHealth());
        Unit::Kill(killer, gorgroth);
    }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);
        instance->SendEncounterUnit(ENCOUNTER_FRAME_ENGAGE, me, 1);

        events.ScheduleEvent(EVENT_SHADOW_BREATH, 8s);
    }

    void EnterEvadeMode(EvadeReason /*why*/) override
    {
        if (_defeated)
            return;

        instance->SendEncounterUnit(ENCOUNTER_FRAME_DISENGAGE, me);
        _EnterEvadeMode();
        _DespawnAtEvade();
    }

    // He is freed instead of killed
    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (damage < me->GetHealth())
            return;

        damage = me->GetHealth() - 1;
        _defeated = true;
    }

    void JustDied(Unit* /*killer*/) override
    {
        instance->SendEncounterUnit(ENCOUNTER_FRAME_DISENGAGE, me);
        _JustDied();
        KillGorgroth();
        me->DespawnOrUnsummon(2s, 168h);
    }

    void UpdateAI(uint32 diff) override
    {
        if (_defeated)
        {
            instance->SendEncounterUnit(ENCOUNTER_FRAME_DISENGAGE, me);
            _JustDied();
            KillGorgroth();
            me->CombatStop(true);
            me->DespawnOrUnsummon(0s, 168h);
            return;
        }

        if (!_awake)
        {
            _playerCheckTimer -= Milliseconds(diff);
            if (_playerCheckTimer > 0ms)
                return;

            _playerCheckTimer = 1s;
            if (me->SelectNearestPlayer(RITUAL_RANGE))
                FinishRitual();
            return;
        }

        if (!UpdateVictim())
            return;

        events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_SHADOW_BREATH:
                    me->CastSpell(me->GetVictim()->GetPosition(), SPELL_SHADOW_BREATH);
                    events.Repeat(15s);
                    break;
                default:
                    break;
            }

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    Milliseconds _playerCheckTimer;
    bool _awake;
    bool _defeated;
};

void AddSC_boss_kalecgos_darkmaul()
{
    RegisterDarkmaulCitadelCreatureAI(boss_kalecgos_darkmaul);
}
