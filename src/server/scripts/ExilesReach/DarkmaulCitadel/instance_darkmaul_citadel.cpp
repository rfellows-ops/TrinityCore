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

#include "ScriptMgr.h"
#include "Creature.h"
#include "GameObject.h"
#include "InstanceScript.h"
#include "Map.h"
#include "Player.h"
#include "TemporarySummon.h"
#include "darkmaul_citadel.h"

static constexpr ObjectData creatureData[] =
{
    { BOSS_TUNK,         DATA_TUNK     },
    { BOSS_GORGROTH,     DATA_GORGROTH },
    { BOSS_RAVNYR,       DATA_RAVNYR   },
    { NPC_BREKA_GRIMAXE, DATA_BREKA    },
    { NPC_SHUJA_GRIMAXE, DATA_SHUJA    },
};

static constexpr DoorData doorData[] =
{
    { GO_TEMP_DOOR, DATA_TUNK, EncounterDoorBehavior::OpenWhenDone },
};

static constexpr DungeonEncounterData encounters[] =
{
    { DATA_TUNK,   {{ 2325 }} },
    { DATA_RAVNYR, {{ 2326 }} }
};

static constexpr Position KalecgosFreedPosition = { 831.4f, -1802.4f, 248.7f, 2.03f };

class instance_darkmaul_citadel : public InstanceMapScript
{
public:
    instance_darkmaul_citadel() : InstanceMapScript(DCScriptName, 2236) { }

    struct instance_darkmaul_citadel_InstanceMapScript: public InstanceScript
    {
        instance_darkmaul_citadel_InstanceMapScript(InstanceMap* map) : InstanceScript(map),
            _shadowyDoorOpen(*this, "ShadowyDoorOpen")
        {
            SetHeaders(DataHeader);
            SetBossNumber(EncounterCount);
            LoadObjectData(creatureData, {});
            LoadDoorData(doorData);
            LoadDungeonEncounterData(encounters);
        }

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);

            switch (creature->GetEntry())
            {
                case NPC_DARKMAUL_SHADOWCALLER:
                    _shadowcallerGUIDs.insert(creature->GetGUID());
                    break;
                case NPC_SHADOWY_ORB:
                    _shadowyOrbGUID = creature->GetGUID();
                    break;
                default:
                    break;
            }
        }

        void OnGameObjectCreate(GameObject* go) override
        {
            InstanceScript::OnGameObjectCreate(go);

            if (go->GetEntry() != GO_SHADOWY_DOOR)
                return;

            _shadowyDoorGUID = go->GetGUID();
            if (_shadowyDoorOpen)
                HandleGameObject(ObjectGuid::Empty, true, go);
        }

        // The shadowcallers uphold the Shadowy Door
        void OnUnitDeath(Unit* unit) override
        {
            if (!_shadowcallerGUIDs.erase(unit->GetGUID()) || !_shadowcallerGUIDs.empty() || _shadowyDoorOpen)
                return;

            _shadowyDoorOpen = true;
            HandleGameObject(_shadowyDoorGUID, true);

            if (Creature* orb = instance->GetCreature(_shadowyOrbGUID))
                orb->DespawnOrUnsummon(0s, 168h);
        }

        bool SetBossState(uint32 id, EncounterState state) override
        {
            if (!InstanceScript::SetBossState(id, state))
                return false;

            // where the fight ended
            if (id == DATA_RAVNYR && state == DONE)
            {
                Creature* kalecgos = GetCreature(DATA_RAVNYR);
                SummonFreedKalecgos(kalecgos ? kalecgos->GetPosition() : KalecgosFreedPosition);
            }

            return true;
        }

        void OnPlayerEnter(Player* player) override
        {
            // the dungeon was left and loaded again after Kalecgos was freed
            if (GetBossState(DATA_RAVNYR) == DONE)
                SummonFreedKalecgos(KalecgosFreedPosition);

            // the rest of the party
            if (player->GetTeam() == HORDE)
            {
                if (!GetCreature(DATA_BREKA))
                    instance->SummonCreature(NPC_BREKA_GRIMAXE, player->GetPosition(), nullptr, 0ms, player);
                if (!GetCreature(DATA_SHUJA))
                    instance->SummonCreature(NPC_SHUJA_GRIMAXE, player->GetPosition(), nullptr, 0ms, player);
            }
        }

    private:
        void SummonFreedKalecgos(Position const& position)
        {
            if (!_freedKalecgosGUID.IsEmpty())
                return;

            if (TempSummon* kalecgos = instance->SummonCreature(NPC_KALECGOS_FREED, position))
                _freedKalecgosGUID = kalecgos->GetGUID();
        }

        PersistentInstanceScriptValue<bool> _shadowyDoorOpen;
        GuidSet _shadowcallerGUIDs;
        ObjectGuid _shadowyOrbGUID;
        ObjectGuid _shadowyDoorGUID;
        ObjectGuid _freedKalecgosGUID;
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new instance_darkmaul_citadel_InstanceMapScript(map);
    }
};

void AddSC_instance_darkmaul_citadel()
{
    new instance_darkmaul_citadel();
}
