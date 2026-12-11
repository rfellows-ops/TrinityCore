-- The Waking Shores, Horde, after Exile's Reach. Safe to run again.
-- An End to Beginnings 59985 -> What's Your Specialty? 90840 -> Home Is Where the Hearth Is 90842 -> Aiding the Dragon Isles 90843
-- Needs the C++ scripts in DragonIsles/zone_the_waking_shores.cpp. Positions come from the quest map markers, not from a packet capture.
SET @GUID := 1990300000; -- our own spawns: creature +24 and +25
SET @MENU := 1990305;    -- gossip menu

-- Kalecgos at the Wild Coast hands out all three, Naleidea ends the last one
DELETE FROM `creature_queststarter` WHERE `quest` IN (90840, 90842, 90843);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(244496, 90840, 0),
(244496, 90842, 0),
(244496, 90843, 0);
DELETE FROM `quest_template_addon` WHERE `ID` IN (90840, 90842, 90843);
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `ScriptName`) VALUES
(90840, 59985, 'quest_whats_your_specialty_wild_coast'),
(90842, 90840, ''),
(90843, 90842, '');

-- Naleidea Rivergleam and the innkeeper Sil'nori Crestshade
UPDATE `creature_template` SET `faction`=35, `npcflag`=2 WHERE `entry`=184841;
UPDATE `creature_template` SET `faction`=35, `npcflag`=1|128|65536, `AIName`='SmartAI' WHERE `entry`=187403;
DELETE FROM `creature` WHERE `guid` IN (@GUID+24, @GUID+25);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
(@GUID+24, 187403, 2444, '0', 3893, -1761, 5.42, 4.5, 10, 0),
(@GUID+25, 184841, 2444, '0', 3904, -1778, 3.8, 4.2, 10, 0);

-- The client's marker for 90843 is in Stormwind, point it at Naleidea
DELETE FROM `quest_poi` WHERE `QuestID`=90843 AND `Idx1`=1;
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `VerifiedBuild`) VALUES
(90843, 0, 1, -1, 0, 0, 2444, 2022, 0);
DELETE FROM `quest_poi_points` WHERE `QuestID`=90843 AND `Idx1`=1;
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(90843, 1, 0, 3904, -1778, 4, 0);

-- Innkeeper: menu and goods of Happy Hal, the innkeeper at the other end of the coast
DELETE FROM `gossip_menu` WHERE `MenuID`=@MENU;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@MENU, 68, 0);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=@MENU;
INSERT INTO `gossip_menu_option` (`MenuID`, `GossipOptionID`, `OptionID`, `OptionNpc`, `OptionText`, `VerifiedBuild`) VALUES
(@MENU, -19903050, 0, 1, 'Let me browse your goods.', 0),
(@MENU, -19903051, 1, 5, 'Make this inn your home.', 0);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=187403;
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES (187403, @MENU, 0);
DELETE FROM `npc_vendor` WHERE `entry`=187403;
DROP TEMPORARY TABLE IF EXISTS `tmp_vendor`;
CREATE TEMPORARY TABLE `tmp_vendor` SELECT * FROM `npc_vendor` WHERE `entry`=187412;
UPDATE `tmp_vendor` SET `entry`=187403, `VerifiedBuild`=0;
INSERT INTO `npc_vendor` SELECT * FROM `tmp_vendor`;
DROP TEMPORARY TABLE `tmp_vendor`;

-- Talking to the innkeeper on 90842: hearthstone, home and credit
DELETE FROM `smart_scripts` WHERE `entryorguid`=187403 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(187403, 0, 0, 0, 64, 100, 56, 6948, 1, 7, 'Sil''nori Crestshade - On Gossip Hello - Give Hearthstone'),
(187403, 0, 1, 0, 64, 100, 11, 3286, 2, 7, 'Sil''nori Crestshade - On Gossip Hello - Cast Bind'),
(187403, 0, 2, 0, 64, 100, 33, 163160, 0, 7, 'Sil''nori Crestshade - On Gossip Hello - Quest Credit ''Home Is Where the Hearth Is''');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=187403 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 1, 187403, 0, 0, 47, 0, 90842, 8, 0, '', 0, 0, 0, '', 'Quest 90842 is in progress'),
(22, 1, 187403, 0, 0, 2, 0, 6948, 1, 1, '', 1, 0, 0, '', 'Player has no hearthstone'),
(22, 2, 187403, 0, 0, 47, 0, 90842, 8, 0, '', 0, 0, 0, '', 'Quest 90842 is in progress'),
(22, 3, 187403, 0, 0, 47, 0, 90842, 8, 0, '', 0, 0, 0, '', 'Quest 90842 is in progress');
