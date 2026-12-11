-- The Waking Shores: The Obsidian Citadel and the Life-Binder Conservatory. Safe to run again.
-- The Obsidian Citadel 65995 (drops at the keep). Killjoy 65993 + Blacktalon Intel 65992 -> Veteran Reinforcements 65996 -> Chasing Sendrax 65997
-- -> Future of the Flights 65998 + Red in Tooth and Claw 65999 (+ Library of Alexstrasza 66000) -> A Last Hope 66001
-- Positions come from the quest map markers, heights from the navmesh. Not from a packet capture.
-- Not built: the Kyrakka cutscene, Sendrax fighting along, her last stand, the speed buff while carrying the egg.
SET @GUID := 1990300000; -- our own spawns: creature +200..+289, gameobject +40..+50
SET @MENU := 1990306; -- gossip menu for NPCs that only talk, shared with the other Waking Shores files

DELETE FROM `gossip_menu` WHERE `MenuID`=@MENU;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@MENU, 68, 0);

DELETE FROM `creature_queststarter` WHERE `quest` IN (65995, 65996, 65997, 65998, 65999, 66000, 66001);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(194774, 65996, 0),
(190155, 65997, 0),
(187406, 65998, 0),
(187406, 65999, 0),
(187406, 66001, 0);
DELETE FROM `gameobject_queststarter` WHERE `quest`=66000;
INSERT INTO `gameobject_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES (377499, 66000, 0);
DELETE FROM `creature_questender` WHERE `quest` IN (65995, 65996, 65997, 65998, 65999, 66000, 66001);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(194772, 65995, 0),
(190155, 65996, 0),
(187406, 65997, 0),
(187406, 65998, 0),
(187406, 65999, 0),
(187406, 66000, 0),
(191895, 66001, 0);
-- 65996 needs both 65992 and 65993, 66001 needs both 65998 and 65999 (negative exclusive groups)
DELETE FROM `quest_template_addon` WHERE `ID` IN (65992, 65993, 65995, 65996, 65997, 65998, 65999, 66000, 66001);
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`, `ExclusiveGroup`, `ProvidedItemCount`) VALUES
(65992, 65991, 65996, -65992, 0),
(65993, 65991, 65996, -65992, 0),
(65995, 65991, 0, 0, 1),
(65996, 0, 0, 0, 1),
(65997, 65996, 0, 0, 0),
(65998, 65997, 66001, -65998, 0),
(65999, 65997, 66001, -65998, 0),
(66000, 65997, 0, 0, 0);

UPDATE `creature_template` SET `faction`=35, `npcflag`=1|2, `AIName`='SmartAI' WHERE `entry` IN (187406, 190155);
UPDATE `creature_template` SET `faction`=35, `npcflag`=2 WHERE `entry` IN (194774, 191895);
UPDATE `creature_template` SET `faction`=35, `npcflag`=1, `AIName`='SmartAI' WHERE `entry` IN (190269, 190771, 191892, 190522);
UPDATE `creature_template` SET `faction`=16 WHERE `entry` IN (186822, 186823, 186825, 188372, 190080);
-- Red in Tooth and Claw: any of the Primalist forces counts
UPDATE `creature_template` SET `KillCredit1`=189975 WHERE `entry` IN (186823, 186825, 188372, 190080);

-- The Obsidian Citadel starts from a drop: always from Meatgrinder Sotok, sometimes from the others at the keep
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `Entry` IN (186777, 190766, 190767, 191446, 186792);
DELETE FROM `creature_loot_template` WHERE `Entry` IN (186777, 190766, 190767, 191446, 186792) AND `Item`=193874;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `MinCount`, `MaxCount`, `Comment`) VALUES
(186777, 0, 193874, 100, 0, 1, 1, 'Qalashi Plans'),
(190766, 0, 193874, 25, 0, 1, 1, 'Qalashi Plans'),
(190767, 0, 193874, 25, 0, 1, 1, 'Qalashi Plans'),
(191446, 0, 193874, 25, 0, 1, 1, 'Qalashi Plans'),
(186792, 0, 193874, 25, 0, 1, 1, 'Qalashi Plans');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=1 AND `SourceEntry`=193874;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(1, 186777, 193874, 0, 0, 47, 0, 65995, 1, 0, '', 0, 0, 0, '', 'Qalashi Plans drop if quest 65995 is not taken'),
(1, 186777, 193874, 0, 0, 2, 0, 193874, 1, 1, '', 1, 0, 0, '', 'Qalashi Plans drop if the player does not have them'),
(1, 190766, 193874, 0, 0, 47, 0, 65995, 1, 0, '', 0, 0, 0, '', 'Qalashi Plans drop if quest 65995 is not taken'),
(1, 190766, 193874, 0, 0, 2, 0, 193874, 1, 1, '', 1, 0, 0, '', 'Qalashi Plans drop if the player does not have them'),
(1, 190767, 193874, 0, 0, 47, 0, 65995, 1, 0, '', 0, 0, 0, '', 'Qalashi Plans drop if quest 65995 is not taken'),
(1, 190767, 193874, 0, 0, 2, 0, 193874, 1, 1, '', 1, 0, 0, '', 'Qalashi Plans drop if the player does not have them'),
(1, 191446, 193874, 0, 0, 47, 0, 65995, 1, 0, '', 0, 0, 0, '', 'Qalashi Plans drop if quest 65995 is not taken'),
(1, 191446, 193874, 0, 0, 2, 0, 193874, 1, 1, '', 1, 0, 0, '', 'Qalashi Plans drop if the player does not have them'),
(1, 186792, 193874, 0, 0, 47, 0, 65995, 1, 0, '', 0, 0, 0, '', 'Qalashi Plans drop if quest 65995 is not taken'),
(1, 186792, 193874, 0, 0, 2, 0, 193874, 1, 1, '', 1, 0, 0, '', 'Qalashi Plans drop if the player does not have them');

DELETE FROM `creature` WHERE `guid` BETWEEN @GUID+200 AND @GUID+289;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`, `VerifiedBuild`) VALUES
(@GUID+200, 194774, 2444, '0', 3614, -351, 106.5, 3.0, 10, 0, 0, 0),
(@GUID+201, 190155, 2444, '0', 3735, 267, 71.6, 3.9, 10, 0, 0, 0),
(@GUID+202, 191895, 2444, '0', 3722, 260, 70.2, 0.5, 10, 0, 0, 0),
(@GUID+203, 187406, 2444, '0', 4046, 251, 54.6, 5.5, 10, 0, 0, 0),
(@GUID+204, 190269, 2444, '0', 4199, 168, 52.1, 5.3, 10, 0, 0, 0),
(@GUID+205, 190771, 2444, '0', 3416, -220, 32.4, 3.74, 30, 0, 0, 0),
(@GUID+206, 190771, 2444, '0', 3477, -211, 38.6, 4.45, 30, 0, 0, 0),
(@GUID+207, 190771, 2444, '0', 3523, 135, 37.9, 4.77, 30, 0, 0, 0),
(@GUID+208, 190771, 2444, '0', 3728, 270, 71.6, 5.65, 30, 0, 0, 0),
(@GUID+209, 190771, 2444, '0', 3726, 277, 71.5, 4.44, 30, 0, 0, 0),
(@GUID+210, 190771, 2444, '0', 3530, 130, 38.1, 5.53, 30, 0, 0, 0),
(@GUID+211, 191892, 2444, '0', 4047, 161, 37.9, 0, 10, 0, 0, 0),
(@GUID+212, 191892, 2444, '0', 4045, 158, 37.3, 0, 10, 0, 0, 0),
(@GUID+213, 190522, 2444, '0', 4223, 112, 55.5, 0, 10, 0, 0, 0),
(@GUID+214, 186822, 2444, '0', 4122, 94, 43.2, 0.17, 45, 4, 1, 0),
(@GUID+215, 186822, 2444, '0', 4116, 91, 43.4, 2.79, 45, 4, 1, 0),
(@GUID+216, 186822, 2444, '0', 4119, 97, 42.4, 5.66, 45, 4, 1, 0),
(@GUID+217, 186822, 2444, '0', 4214, 198, 39.5, 3.89, 45, 4, 1, 0),
(@GUID+218, 186822, 2444, '0', 4208, 195, 40.8, 5.41, 45, 4, 1, 0),
(@GUID+219, 186822, 2444, '0', 4211, 201, 38.3, 0.68, 45, 4, 1, 0),
(@GUID+220, 186822, 2444, '0', 4214, 358, 41.9, 2.81, 45, 4, 1, 0),
(@GUID+221, 186822, 2444, '0', 4108, 221, 38.3, 1.48, 45, 4, 1, 0),
(@GUID+222, 186822, 2444, '0', 4050, 163, 38.8, 3.26, 45, 4, 1, 0),
(@GUID+223, 186822, 2444, '0', 4044, 160, 37.5, 3.44, 45, 4, 1, 0),
(@GUID+224, 186822, 2444, '0', 4047, 166, 38.3, 0.08, 45, 4, 1, 0),
(@GUID+225, 186823, 2444, '0', 4227, 156, 54.4, 2.56, 90, 5, 1, 0),
(@GUID+226, 186825, 2444, '0', 4281, 288, 55.4, 2.64, 90, 5, 1, 0),
(@GUID+227, 188372, 2444, '0', 4176, 141, 45.1, 4.94, 90, 5, 1, 0),
(@GUID+228, 190080, 2444, '0', 4134, 159, 39.5, 1.38, 90, 5, 1, 0),
(@GUID+229, 186823, 2444, '0', 4026, 240, 54.3, 1.77, 90, 5, 1, 0),
(@GUID+230, 186825, 2444, '0', 4230, 282, 54.5, 4.9, 90, 5, 1, 0),
(@GUID+231, 188372, 2444, '0', 4212, 135, 52.0, 0.43, 90, 5, 1, 0),
(@GUID+232, 190080, 2444, '0', 4209, 252, 50.8, 3.22, 90, 5, 1, 0),
(@GUID+233, 186823, 2444, '0', 4026, 153, 39.1, 1.32, 90, 5, 1, 0),
(@GUID+234, 186825, 2444, '0', 4155, 312, 42.8, 3.99, 90, 5, 1, 0),
(@GUID+235, 188372, 2444, '0', 4197, 222, 53.4, 3.57, 90, 5, 1, 0),
(@GUID+236, 190080, 2444, '0', 4158, 372, 58.3, 0.57, 90, 5, 1, 0),
(@GUID+237, 186823, 2444, '0', 4089, 264, 49.1, 4.38, 90, 5, 1, 0),
(@GUID+238, 186825, 2444, '0', 4203, 279, 50.9, 2.44, 90, 5, 1, 0),
(@GUID+239, 188372, 2444, '0', 4137, 339, 52.4, 1.92, 90, 5, 1, 0),
(@GUID+240, 190080, 2444, '0', 4167, 108, 39.0, 5.14, 90, 5, 1, 0),
(@GUID+241, 186823, 2444, '0', 4083, 147, 40.1, 4.67, 90, 5, 1, 0),
(@GUID+242, 186825, 2444, '0', 4185, 258, 44.1, 1.86, 90, 5, 1, 0),
(@GUID+243, 188372, 2444, '0', 4227, 228, 47.9, 4.07, 90, 5, 1, 0),
(@GUID+244, 190080, 2444, '0', 4047, 132, 42.5, 0.74, 90, 5, 1, 0),
(@GUID+245, 186823, 2444, '0', 4119, 252, 38.8, 3.11, 90, 5, 1, 0),
(@GUID+246, 186825, 2444, '0', 4122, 306, 51.7, 0.5, 90, 5, 1, 0),
(@GUID+247, 188372, 2444, '0', 4074, 282, 51.7, 3.84, 90, 5, 1, 0),
(@GUID+248, 190080, 2444, '0', 4110, 144, 41.1, 5.5, 90, 5, 1, 0),
(@GUID+249, 186823, 2444, '0', 4179, 354, 59.3, 3.82, 90, 5, 1, 0),
(@GUID+250, 186825, 2444, '0', 4176, 234, 38.7, 0.24, 90, 5, 1, 0);

-- Library of Alexstrasza: the books are chests without loot, make them usable on the quest
UPDATE `gameobject_template` SET `type`=10, `Data0`=2763, `Data1`=66000, `Data2`=0, `Data3`=3000, `Data5`=1, `Data20`=1, `Data4`=0, `Data6`=0, `Data7`=0, `Data8`=0, `Data9`=0, `Data10`=0, `Data11`=0, `Data12`=0, `Data13`=0, `Data14`=0, `Data15`=0, `Data16`=0, `Data17`=0, `Data18`=0, `Data19`=0, `Data21`=0, `Data22`=0, `Data23`=0, `Data24`=0, `Data25`=0, `Data26`=0, `Data27`=0, `Data28`=0, `Data29`=0, `Data30`=0, `Data31`=0, `Data32`=0, `Data33`=0, `Data34`=0, `AIName`='SmartGameObjectAI' WHERE `entry` BETWEEN 376941 AND 376946;
DELETE FROM `gameobject` WHERE `guid` BETWEEN @GUID+40 AND @GUID+50;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `VerifiedBuild`) VALUES
(@GUID+40, 377499, 2444, '0', 4059, 244, 55.8, 0, 0, 0, 0, 1, 10, 255, 1, 0),
(@GUID+41, 376941, 2444, '0', 4016, 231, 54.6, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+42, 376942, 2444, '0', 4062, 234, 56.8, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+43, 376943, 2444, '0', 4119, 344, 51.4, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+44, 376944, 2444, '0', 4167, 403, 61.4, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+45, 376945, 2444, '0', 4200, 407, 58.4, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+46, 376946, 2444, '0', 4245, 399, 53.3, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+47, 376941, 2444, '0', 4308, 296, 55.9, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+48, 376942, 2444, '0', 4303, 239, 55.9, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+49, 376943, 2444, '0', 4117, 42, 52.1, 0, 0, 0, 0, 1, 30, 255, 1, 0),
(@GUID+50, 376944, 2444, '0', 4006, 87, 46.4, 0, 0, 0, 0, 1, 30, 255, 1, 0);

-- Talking to these NPCs, using the eggs and the books gives the credit
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (187406, 190155, 190269, 190771, 191892, 190522);
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES
(187406, @MENU, 0),
(190155, @MENU, 0),
(190269, @MENU, 0),
(190771, @MENU, 0),
(191892, @MENU, 0),
(190522, @MENU, 0);
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (187406, 190155, 190269, 190771, 191892, 190522) AND `source_type`=0) OR (`entryorguid` BETWEEN 376941 AND 376946 AND `source_type`=1);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(187406, 0, 0, 0, 64, 100, 0, 0, 0, 0, 33, 187406, 7, 'Sendrax - On Gossip Hello - Quest Credit ''Chasing Sendrax'''),
(190155, 0, 0, 0, 64, 100, 0, 0, 0, 0, 33, 190155, 7, 'Caretaker Azkra - On Gossip Hello - Quest Credit ''Veteran Reinforcements'''),
(190155, 0, 1, 0, 64, 100, 0, 0, 0, 0, 33, 190211, 7, 'Caretaker Azkra - On Gossip Hello - Quest Credit ''A Last Hope'''),
(190269, 0, 0, 0, 64, 100, 0, 0, 0, 0, 33, 190269, 7, 'Sendrax - On Gossip Hello - Quest Credit ''A Last Hope'''),
(190522, 0, 0, 0, 64, 100, 0, 0, 0, 0, 33, 191888, 7, 'Infused Dragon Egg - On Gossip Hello - Quest Credit ''A Last Hope'''),
(191892, 0, 0, 0, 64, 100, 0, 0, 0, 0, 33, 191884, 7, 'Infused Dragon Egg - On Gossip Hello - Quest Credit ''Future of the Flights'''),
(190771, 0, 0, 1, 64, 100, 0, 0, 0, 0, 33, 190771, 7, 'Injured Ruby Culler - On Gossip Hello - Quest Credit ''Veteran Reinforcements'''),
(190771, 0, 1, 0, 61, 100, 0, 0, 0, 0, 41, 2000, 1, 'Injured Ruby Culler - On Link - Despawn'),
(376941, 1, 0, 0, 64, 100, 0, 0, 0, 0, 33, 189921, 7, 'Book - On Gossip Hello - Quest Credit ''Library of Alexstrasza'''),
(376942, 1, 0, 0, 64, 100, 0, 0, 0, 0, 33, 189921, 7, 'Book - On Gossip Hello - Quest Credit ''Library of Alexstrasza'''),
(376943, 1, 0, 0, 64, 100, 0, 0, 0, 0, 33, 189921, 7, 'Book - On Gossip Hello - Quest Credit ''Library of Alexstrasza'''),
(376944, 1, 0, 0, 64, 100, 0, 0, 0, 0, 33, 189921, 7, 'Book - On Gossip Hello - Quest Credit ''Library of Alexstrasza'''),
(376945, 1, 0, 0, 64, 100, 0, 0, 0, 0, 33, 189921, 7, 'Book - On Gossip Hello - Quest Credit ''Library of Alexstrasza'''),
(376946, 1, 0, 0, 64, 100, 0, 0, 0, 0, 33, 189921, 7, 'Book - On Gossip Hello - Quest Credit ''Library of Alexstrasza''');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=190771 AND `SourceId`=0;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry` IN (187406, 190269, 191895);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 1, 190771, 0, 0, 47, 0, 65996, 8, 0, '', 0, 0, 0, '', 'Quest 65996 is in progress'),
(32, 5, 187406, 0, 0, 47, 0, 66001, 74, 0, '', 1, 0, 0, '', 'Sendrax is in the ruins until quest 66001 is taken'),
(32, 5, 187406, 0, 1, 47, 0, 66000, 10, 0, '', 0, 0, 0, '', 'Sendrax stays for the turn-in while quest 66000 is in progress | complete'),
(32, 5, 190269, 0, 0, 47, 0, 66001, 8, 0, '', 0, 0, 0, '', 'Sendrax is at the ritual site while quest 66001 is in progress'),
(32, 5, 191895, 0, 0, 47, 0, 66001, 74, 0, '', 0, 0, 0, '', 'Selistra is at the outpost once quest 66001 is taken');
