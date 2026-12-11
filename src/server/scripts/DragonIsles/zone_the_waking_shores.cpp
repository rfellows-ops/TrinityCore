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

#include "DB2Structure.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellAuraDefines.h"
#include "SpellInfo.h"

enum WakingShoresNewPlayerQuests
{
    NPC_CREDIT_ACTIVATE_SPECIALIZATION  = 163033,
    NPC_CREDIT_RIDE_MOUNT               = 239009,

    SPELL_APPRENTICE_RIDING             = 33388,
    SPELL_MOUNT_BROWN_HORSE             = 458,
    SPELL_MOUNT_BROWN_WOLF              = 6654,
    SPELL_MOUNT_BROWN_KODO              = 18990,
    SPELL_MOUNT_RED_SKELETAL_HORSE      = 17462,
    SPELL_MOUNT_TURQUOISE_RAPTOR        = 10796,
    SPELL_MOUNT_BLACK_HAWKSTRIDER       = 35022,
    SPELL_MOUNT_GOBLIN_TRIKE            = 87090
};

// 90840 - What's Your Specialty?
class quest_whats_your_specialty_wild_coast : public QuestScript
{
public:
    quest_whats_your_specialty_wild_coast() : QuestScript("quest_whats_your_specialty_wild_coast") { }

    void OnQuestStatusChange(Player* player, Quest const* /*quest*/, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
    {
        switch (newStatus)
        {
            case QUEST_STATUS_INCOMPLETE:
                // Activating Specialization (200749) gives the credit, but not to players who chose one before they took the quest
                if (ChrSpecializationEntry const* specialization = player->GetPrimarySpecializationEntry())
                    if (specialization->OrderIndex != INITIAL_SPECIALIZATION_INDEX)
                        player->KilledMonsterCredit(NPC_CREDIT_ACTIVATE_SPECIALIZATION);
                break;
            case QUEST_STATUS_REWARDED:
                // "Take this riding mount."
                player->LearnSpell(SPELL_APPRENTICE_RIDING, false);
                player->LearnSpell(GetMountSpell(player), false);
                break;
            default:
                break;
        }
    }

private:
    static uint32 GetMountSpell(Player const* player)
    {
        switch (player->GetRace())
        {
            case RACE_TAUREN:
            case RACE_HIGHMOUNTAIN_TAUREN:
                return SPELL_MOUNT_BROWN_KODO;
            case RACE_UNDEAD_PLAYER:
                return SPELL_MOUNT_RED_SKELETAL_HORSE;
            case RACE_TROLL:
            case RACE_ZANDALARI_TROLL:
                return SPELL_MOUNT_TURQUOISE_RAPTOR;
            case RACE_BLOODELF:
            case RACE_NIGHTBORNE:
                return SPELL_MOUNT_BLACK_HAWKSTRIDER;
            case RACE_GOBLIN:
                return SPELL_MOUNT_GOBLIN_TRIKE;
            default:
                return player->GetTeam() == HORDE ? SPELL_MOUNT_BROWN_WOLF : SPELL_MOUNT_BROWN_HORSE;
        }
    }
};

// 90842 - Home Is Where the Hearth Is, and every other quest that asks to ride a mount
class player_ride_mount_credit : public PlayerScript
{
public:
    player_ride_mount_credit() : PlayerScript("player_ride_mount_credit") { }

    void OnSpellCast(Player* player, Spell* spell, bool /*skipCheck*/) override
    {
        if (spell->GetSpellInfo()->HasAura(SPELL_AURA_MOUNTED))
            player->KilledMonsterCredit(NPC_CREDIT_RIDE_MOUNT);
    }
};

void AddSC_zone_the_waking_shores()
{
    new quest_whats_your_specialty_wild_coast();
    new player_ride_mount_credit();
}
