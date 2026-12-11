-- The Waking Shores: Dragonheart Outpost and Scalecracker Keep. Safe to run again.
-- Reporting for Duty 65760 -> Invader Djaradin 65989 + Deliver Whelps From Evil 65990 -> Time for a Reckoning 65991 -> Killjoy 65993 + Blacktalon Intel 65992
-- NPC positions come from the quest map markers, heights from the navmesh. Enemies are spread over walkable ground. Not from a packet capture.
-- Not built: the ride with Sendrax, the whelplings flying off, and the talks between NPCs.
SET @GUID := 1990300000; -- our own spawns: creature +110..+117 NPCs, +120..+127 whelplings, +130..+155 djaradin, +160..+181 keep
SET @MENU := 1990306; -- gossip menu for NPCs that only talk, shared with the other Waking Shores files

DELETE FROM `gossip_menu` WHERE `MenuID`=@MENU;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@MENU, 68, 0);

DELETE FROM `creature_queststarter` WHERE `quest` IN (65760, 65989, 65990, 65991, 65992, 65993);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(193363, 65760, 0),
(186584, 65989, 0),
(186584, 65990, 0),
(186584, 65991, 0),
(186640, 65992, 0),
(186640, 65993, 0);
DELETE FROM `creature_questender` WHERE `quest` IN (65760, 65989, 65990, 65991, 65992, 65993);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(186584, 65760, 0),
(186584, 65989, 0),
(186584, 65990, 0),
(186640, 65991, 0),
(194772, 65992, 0),
(194772, 65993, 0);
-- 65991 needs both 65989 and 65990 (negative exclusive group)
DELETE FROM `quest_template_addon` WHERE `ID` IN (65760, 65989, 65990, 65991, 65992, 65993);
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`, `ExclusiveGroup`) VALUES
(65760, 69914, 0, 0),
(65989, 65760, 65991, -65989),
(65990, 65760, 65991, -65989),
(65992, 65991, 65996, -65992),
(65993, 65991, 65996, -65992);

UPDATE `creature_template` SET `faction`=35, `npcflag`=1|2, `AIName`='SmartAI' WHERE `entry` IN (193363, 186584, 186640);
UPDATE `creature_template` SET `faction`=35, `npcflag`=2 WHERE `entry`=194772;
UPDATE `creature_template` SET `faction`=35, `npcflag`=0 WHERE `entry`=186767;
UPDATE `creature_template` SET `faction`=35, `npcflag`=1, `AIName`='SmartAI' WHERE `entry` IN (188299, 190563, 190564, 194231);
UPDATE `creature_template` SET `faction`=16 WHERE `entry` IN (195032, 191833, 186777, 190766, 190767, 191446, 186792);

DELETE FROM `creature` WHERE `guid` BETWEEN @GUID+110 AND @GUID+181;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`, `VerifiedBuild`) VALUES
(@GUID+110, 186584, 2444, '0', 3203, -1026, 36.0, 2.6, 10, 0, 0, 0),
(@GUID+111, 186640, 2444, '0', 3511, -639, 118.5, 4, 10, 0, 0, 0),
(@GUID+112, 186767, 2444, '0', 3514, -636, 118.5, 4, 10, 0, 0, 0),
(@GUID+113, 188299, 2444, '0', 3599, -375, 71.3, 5, 10, 0, 0, 0),
(@GUID+114, 190563, 2444, '0', 3837, -406, 58.5, 3, 10, 0, 0, 0),
(@GUID+115, 190564, 2444, '0', 3811, -538, 45.8, 2, 10, 0, 0, 0),
(@GUID+116, 194772, 2444, '0', 3608, -344, 106.5, 5, 10, 0, 0, 0),
(@GUID+117, 186777, 2444, '0', 3806, -366, 60.2, 4, 60, 0, 0, 0),
(@GUID+120, 194231, 2444, '0', 2997, -1040, 37.3, 5.64, 30, 0, 0, 0),
(@GUID+121, 194231, 2444, '0', 3071, -872, 34.6, 5.28, 30, 0, 0, 0),
(@GUID+122, 194231, 2444, '0', 2962, -919, 35.3, 6.0, 30, 0, 0, 0),
(@GUID+123, 194231, 2444, '0', 2966, -916, 35.3, 4.38, 30, 0, 0, 0),
(@GUID+124, 194231, 2444, '0', 2892, -1008, 63.1, 5.23, 30, 0, 0, 0),
(@GUID+130, 195032, 2444, '0', 2970, -948, 32.6, 2.21, 90, 5, 1, 0),
(@GUID+131, 191833, 2444, '0', 3027, -978, 32.3, 3.28, 90, 5, 1, 0),
(@GUID+132, 195032, 2444, '0', 2997, -939, 32.2, 3.38, 90, 5, 1, 0),
(@GUID+133, 191833, 2444, '0', 2985, -975, 32.2, 0.98, 90, 5, 1, 0),
(@GUID+134, 195032, 2444, '0', 2976, -1014, 37.0, 3.9, 90, 5, 1, 0),
(@GUID+135, 191833, 2444, '0', 2973, -1035, 36.0, 2.53, 90, 5, 1, 0),
(@GUID+136, 195032, 2444, '0', 2883, -1026, 46.3, 0.74, 90, 5, 1, 0),
(@GUID+137, 191833, 2444, '0', 2919, -984, 45.5, 0.43, 90, 5, 1, 0),
(@GUID+138, 195032, 2444, '0', 2955, -966, 34.4, 3.12, 90, 5, 1, 0),
(@GUID+139, 191833, 2444, '0', 2994, -996, 33.1, 0.78, 90, 5, 1, 0),
(@GUID+140, 195032, 2444, '0', 3015, -999, 33.9, 5.29, 90, 5, 1, 0),
(@GUID+141, 191833, 2444, '0', 2934, -957, 35.5, 3.46, 90, 5, 1, 0),
(@GUID+142, 195032, 2444, '0', 3039, -918, 34.9, 2.72, 90, 5, 1, 0),
(@GUID+143, 191833, 2444, '0', 3015, -954, 32.4, 1.78, 90, 5, 1, 0),
(@GUID+144, 195032, 2444, '0', 3060, -903, 35.6, 4.37, 90, 5, 1, 0),
(@GUID+145, 191833, 2444, '0', 2937, -1002, 43.3, 0.14, 90, 5, 1, 0),
(@GUID+146, 195032, 2444, '0', 2901, -1035, 40.9, 1.03, 90, 5, 1, 0),
(@GUID+147, 191833, 2444, '0', 3006, -975, 32.3, 2.64, 90, 5, 1, 0),
(@GUID+148, 195032, 2444, '0', 2997, -1017, 35.6, 2.7, 90, 5, 1, 0),
(@GUID+149, 191833, 2444, '0', 2904, -1014, 41.6, 3.18, 90, 5, 1, 0),
(@GUID+150, 195032, 2444, '0', 3066, -879, 34.5, 0.85, 90, 5, 1, 0),
(@GUID+160, 190766, 2444, '0', 3738, -399, 56.6, 4.15, 120, 5, 1, 0),
(@GUID+161, 190767, 2444, '0', 3711, -510, 44.7, 1.38, 120, 5, 1, 0),
(@GUID+162, 191446, 2444, '0', 3564, -369, 70.1, 1.84, 120, 5, 1, 0),
(@GUID+163, 186792, 2444, '0', 3786, -405, 57.0, 2.73, 120, 5, 1, 0),
(@GUID+164, 190766, 2444, '0', 3810, -411, 57.7, 1.88, 120, 5, 1, 0),
(@GUID+165, 190767, 2444, '0', 3768, -516, 43.4, 1.95, 120, 5, 1, 0),
(@GUID+166, 191446, 2444, '0', 3609, -513, 53.7, 0.86, 120, 5, 1, 0),
(@GUID+167, 186792, 2444, '0', 3738, -507, 44.6, 4.66, 120, 5, 1, 0),
(@GUID+168, 190766, 2444, '0', 3792, -429, 56.8, 4.66, 120, 5, 1, 0),
(@GUID+169, 190767, 2444, '0', 3561, -345, 70.3, 5.27, 120, 5, 1, 0),
(@GUID+170, 191446, 2444, '0', 3633, -597, 50.2, 1.22, 120, 5, 1, 0),
(@GUID+171, 186792, 2444, '0', 3759, -450, 54.0, 5.15, 120, 5, 1, 0),
(@GUID+172, 190766, 2444, '0', 3765, -420, 56.6, 4.16, 120, 5, 1, 0),
(@GUID+173, 190767, 2444, '0', 3807, -498, 44.5, 0.35, 120, 5, 1, 0),
(@GUID+174, 191446, 2444, '0', 3651, -516, 49.7, 1.9, 120, 5, 1, 0),
(@GUID+175, 186792, 2444, '0', 3576, -507, 57.1, 5.16, 120, 5, 1, 0),
(@GUID+176, 190766, 2444, '0', 3594, -483, 56.1, 5.4, 120, 5, 1, 0),
(@GUID+177, 190767, 2444, '0', 3738, -375, 58.4, 0.1, 120, 5, 1, 0),
(@GUID+178, 191446, 2444, '0', 3579, -408, 64.8, 3.81, 120, 5, 1, 0),
(@GUID+179, 186792, 2444, '0', 3684, -510, 47.2, 4.19, 120, 5, 1, 0),
(@GUID+180, 190766, 2444, '0', 3591, -441, 61.2, 3.36, 120, 5, 1, 0),
(@GUID+181, 190767, 2444, '0', 3741, -570, 44.0, 3.2, 120, 5, 1, 0);

-- Talking to these NPCs gives the credit
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (193363, 186584, 186640, 188299, 190563, 190564, 194231);
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES
(193363, @MENU, 0),
(186584, @MENU, 0),
(186640, @MENU, 0),
(188299, @MENU, 0),
(190563, @MENU, 0),
(190564, @MENU, 0),
(194231, @MENU, 0);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (193363, 186584, 186640, 188299, 190563, 190564, 194231) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(193363, 0, 0, 0, 64, 100, 33, 193423, 7, 'Sendrax - On Gossip Hello - Quest Credit ''Reporting for Duty'''),
(186584, 0, 0, 0, 64, 100, 33, 194125, 7, 'Commander Lethanak - On Gossip Hello - Quest Credit ''Reporting for Duty'''),
(186584, 0, 1, 0, 64, 100, 33, 186584, 7, 'Commander Lethanak - On Gossip Hello - Quest Credit ''Time for a Reckoning'''),
(186640, 0, 0, 0, 64, 100, 33, 186640, 7, 'Wrathion - On Gossip Hello - Quest Credit ''Time for a Reckoning'''),
(188299, 0, 0, 0, 64, 100, 33, 188299, 7, 'Talonstalker Kavia - On Gossip Hello - Quest Credit ''Blacktalon Intel'''),
(190563, 0, 0, 0, 64, 100, 33, 190563, 7, 'Left - On Gossip Hello - Quest Credit ''Blacktalon Intel'''),
(190564, 0, 0, 0, 64, 100, 33, 190564, 7, 'Right - On Gossip Hello - Quest Credit ''Blacktalon Intel'''),
(194231, 0, 0, 1, 64, 100, 33, 194231, 7, 'Whimpering Whelpling - On Gossip Hello - Quest Credit ''Deliver Whelps From Evil'''),
(194231, 0, 1, 0, 61, 100, 41, 2000, 1, 'Whimpering Whelpling - On Link - Despawn');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=194231 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 1, 194231, 0, 0, 47, 0, 65990, 8, 0, '', 0, 0, 0, '', 'Quest 65990 is in progress');
