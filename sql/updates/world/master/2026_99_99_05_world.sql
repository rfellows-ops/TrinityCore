-- The Waking Shores, Horde: Wild Coast to Wingrest Embassy. Safe to run again.
-- Explorers in Peril 65452 + Primal Pests 65453 + Practice Materials 65451 -> Where is Wrathion? 69910
-- NPC positions come from the quest map markers, enemies are spread over level ground in the marked area. Not from a packet capture.
SET @GUID := 1990300000; -- our own spawns: creature +30..+37 NPCs, +50..+74 whelps, +80..+95 drakes; gameobject +30
SET @MENU := 1990306;    -- gossip menu

-- Quest givers at the coast, turn-ins at the embassy
DELETE FROM `creature_queststarter` WHERE `quest` IN (65451, 65452, 65453, 69910);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(184841, 65452, 0),
(184858, 65453, 0),
(184844, 65451, 0),
(193366, 69910, 0);
DELETE FROM `creature_questender` WHERE `quest` IN (65451, 65452, 65453, 69910);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(193366, 65452, 0),
(187235, 65453, 0),
(187236, 65451, 0),
(193362, 69910, 0);

-- 69910 needs all three (negative exclusive group)
DELETE FROM `quest_template_addon` WHERE `ID` IN (65451, 65452, 65453, 69910);
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`, `ExclusiveGroup`) VALUES
(65451, 0, 69910, -65451),
(65452, 0, 69910, -65451),
(65453, 0, 69910, -65451);

UPDATE `creature_template` SET `faction`=35, `npcflag`=2 WHERE `entry` IN (184858, 184844, 193366, 187235, 187236);
UPDATE `creature_template` SET `faction`=35, `npcflag`=1|2, `AIName`='SmartAI' WHERE `entry`=193362;
UPDATE `creature_template` SET `faction`=35, `npcflag`=1, `AIName`='SmartAI' WHERE `entry` IN (187151, 187157);
UPDATE `creature_template` SET `faction`=16 WHERE `entry` IN (184862, 184869);

-- Scales for Practice Materials
UPDATE `creature_template_difficulty` SET `LootID`=184862 WHERE `Entry`=184862;
DELETE FROM `creature_loot_template` WHERE `Entry`=184862;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `MinCount`, `MaxCount`, `Comment`) VALUES
(184862, 0, 189565, 100, 1, 1, 2, 'Primal Proto-Whelp Scale');

DELETE FROM `creature` WHERE `guid` BETWEEN @GUID+30 AND @GUID+95;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`, `VerifiedBuild`) VALUES
(@GUID+30, 184858, 2444, '0', 3905, -1781, 4.2, 4.2, 10, 0, 0, 0),
(@GUID+31, 184844, 2444, '0', 3903.01, -1772.75, 4.77, 6.192, 10, 0, 0, 0),
(@GUID+32, 187151, 2444, '0', 3786, -1516, 31.7, 4, 10, 0, 0, 0),
(@GUID+33, 187157, 2444, '0', 4079, -1632, 3.8, 3, 10, 0, 0, 0),
(@GUID+34, 193366, 2444, '0', 3587, -1461, 91.6, 2.5, 10, 0, 0, 0),
(@GUID+35, 187235, 2444, '0', 3616, -1432, 95.6, 3.5, 10, 0, 0, 0),
(@GUID+36, 187236, 2444, '0', 3604, -1405, 99.0, 4, 10, 0, 0, 0),
(@GUID+37, 193362, 2444, '0', 3582, -1456, 91.4, 5.5, 10, 0, 0, 0),
(@GUID+50, 184862, 2444, '0', 3884.2, -1708.0, 11.9, 4.6, 60, 6, 1, 0),
(@GUID+51, 184862, 2444, '0', 3969.2, -1727.3, 22.5, 3.46, 60, 6, 1, 0),
(@GUID+52, 184862, 2444, '0', 3818.2, -1722.8, 8.1, 1.19, 60, 6, 1, 0),
(@GUID+53, 184862, 2444, '0', 4023.2, -1674.0, 15.2, 2.98, 60, 6, 1, 0),
(@GUID+54, 184862, 2444, '0', 3880.2, -1545.0, 35.4, 5.87, 60, 6, 1, 0),
(@GUID+55, 184862, 2444, '0', 3917.8, -1671.6, 18.4, 0.67, 60, 6, 1, 0),
(@GUID+56, 184862, 2444, '0', 3989.7, -1674.5, 16.1, 5.14, 60, 6, 1, 0),
(@GUID+57, 184862, 2444, '0', 3810.2, -1581.3, 35.6, 2.71, 60, 6, 1, 0),
(@GUID+58, 184862, 2444, '0', 3998.8, -1604.6, 26.8, 3.11, 60, 6, 1, 0),
(@GUID+59, 184862, 2444, '0', 3980.8, -1599.4, 24.9, 5.24, 60, 6, 1, 0),
(@GUID+60, 184862, 2444, '0', 3815.3, -1556.8, 35.5, 2.47, 60, 6, 1, 0),
(@GUID+61, 184862, 2444, '0', 3826.9, -1589.6, 34.3, 3.18, 60, 6, 1, 0),
(@GUID+62, 184862, 2444, '0', 3854.3, -1705.2, 12.5, 4.32, 60, 6, 1, 0),
(@GUID+63, 184862, 2444, '0', 3800.1, -1707.9, 4.8, 6.17, 60, 6, 1, 0),
(@GUID+64, 184862, 2444, '0', 3959.7, -1708.6, 18.6, 2.15, 60, 6, 1, 0),
(@GUID+65, 184862, 2444, '0', 3937.3, -1709.1, 18.0, 5.23, 60, 6, 1, 0),
(@GUID+66, 184862, 2444, '0', 3937.3, -1505.3, 16.3, 4.44, 60, 6, 1, 0),
(@GUID+67, 184862, 2444, '0', 3843.4, -1555.9, 34.7, 3.99, 60, 6, 1, 0),
(@GUID+68, 184862, 2444, '0', 3867.4, -1575.3, 37.8, 2.54, 60, 6, 1, 0),
(@GUID+69, 184862, 2444, '0', 4048.7, -1635.4, 10.3, 2.18, 60, 6, 1, 0),
(@GUID+70, 184862, 2444, '0', 4048.3, -1655.7, 10.2, 0.34, 60, 6, 1, 0),
(@GUID+71, 184862, 2444, '0', 3969.8, -1549.1, 24.7, 0.82, 60, 6, 1, 0),
(@GUID+72, 184862, 2444, '0', 3792, -1522, 36.8, 0.44, 60, 6, 1, 0),
(@GUID+73, 184862, 2444, '0', 3782, -1523, 38.0, 4.65, 60, 6, 1, 0),
(@GUID+74, 184862, 2444, '0', 3793, -1511, 31.6, 1.61, 60, 6, 1, 0),
(@GUID+80, 184869, 2444, '0', 3987.5, -1620.1, 24.5, 1.03, 60, 6, 1, 0),
(@GUID+81, 184869, 2444, '0', 3980.2, -1690.9, 17.9, 0.53, 60, 6, 1, 0),
(@GUID+82, 184869, 2444, '0', 3812.4, -1539.9, 32.2, 5.28, 60, 6, 1, 0),
(@GUID+83, 184869, 2444, '0', 3820.0, -1621.1, 32.8, 5.47, 60, 6, 1, 0),
(@GUID+84, 184869, 2444, '0', 3800.8, -1601.1, 35.7, 4.21, 60, 6, 1, 0),
(@GUID+85, 184869, 2444, '0', 3947.6, -1613.7, 24.3, 1.77, 60, 6, 1, 0),
(@GUID+86, 184869, 2444, '0', 3791.0, -1674.7, 5.5, 1.52, 60, 6, 1, 0),
(@GUID+87, 184869, 2444, '0', 3791.2, -1576.0, 36.5, 1.84, 60, 6, 1, 0),
(@GUID+88, 184869, 2444, '0', 3998.6, -1506.5, 5.8, 2.89, 60, 6, 1, 0),
(@GUID+89, 184869, 2444, '0', 3781.5, -1550.8, 36.9, 0.99, 60, 6, 1, 0),
(@GUID+90, 184869, 2444, '0', 4007.5, -1670.5, 15.2, 2.8, 60, 6, 1, 0),
(@GUID+91, 184869, 2444, '0', 3969.6, -1632.2, 22.7, 1.65, 60, 6, 1, 0),
(@GUID+92, 184869, 2444, '0', 3794.3, -1533.1, 36.1, 6.04, 60, 6, 1, 0),
(@GUID+93, 184869, 2444, '0', 3915.0, -1689.1, 15.5, 6.11, 60, 6, 1, 0),
(@GUID+94, 184869, 2444, '0', 3870.6, -1725.8, 10.7, 3.44, 60, 6, 1, 0),
(@GUID+95, 184869, 2444, '0', 3842.6, -1726.5, 9.0, 1.54, 60, 6, 1, 0);

-- Pathfinder Poppy is under the rib cage; using it casts the rescue credit (372984)
DELETE FROM `gameobject` WHERE `guid`=@GUID+30;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `VerifiedBuild`) VALUES
(@GUID+30, 376502, 2444, '0', 3971, -1760, 24, 0, 0, 0, 0, 1, 10, 255, 1, 0);
DELETE FROM `creature` WHERE `guid`=@GUID+38;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
(@GUID+38, 187143, 2444, '0', 3971, -1760, 24, 1, 10, 0);
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=187143;

-- Archivist Spearblossom, Spelunker Lazee and Sendrax: credit for talking to them
DELETE FROM `gossip_menu` WHERE `MenuID`=@MENU;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@MENU, 68, 0);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (187151, 187157, 193362);
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES
(187151, @MENU, 0),
(187157, @MENU, 0),
(193362, @MENU, 0);
DELETE FROM `creature_text` WHERE `CreatureID` IN (187151, 187157) AND `GroupID`=0;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `comment`) VALUES
(187151, 0, 0, 'Thanks for the save, buddy.', 12, 0, 100, 'Spelunker Lazee'),
(187157, 0, 0, 'I was almost proto-dragon food...', 12, 0, 100, 'Archivist Spearblossom');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (187151, 187157, 193362) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(187151, 0, 0, 1, 64, 100, 33, 189839, 7, 'Spelunker Lazee - On Gossip Hello - Quest Credit ''Explorers in Peril'''),
(187151, 0, 1, 0, 61, 100, 1, 0, 7, 'Spelunker Lazee - On Link - Say Line 0'),
(187157, 0, 0, 1, 64, 100, 33, 189837, 7, 'Archivist Spearblossom - On Gossip Hello - Quest Credit ''Explorers in Peril'''),
(187157, 0, 1, 0, 61, 100, 1, 0, 7, 'Archivist Spearblossom - On Link - Say Line 0'),
(193362, 0, 0, 0, 64, 100, 33, 193817, 7, 'Sendrax - On Gossip Hello - Quest Credit ''Where is Wrathion?''');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry` IN (187151, 187157) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 1, 187151, 0, 0, 47, 0, 65452, 8, 0, '', 0, 0, 0, '', 'Quest 65452 is in progress'),
(22, 1, 187157, 0, 0, 47, 0, 65452, 8, 0, '', 0, 0, 0, '', 'Quest 65452 is in progress');

-- Each of the three goes from the coast to the embassy once their quest is complete
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry` IN (184841, 184844, 184858, 187235, 187236, 193366);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 184841, 0, 0, 47, 0, 65452, 66, 0, '', 1, 0, 0, '', 'Naleidea is at the coast until quest 65452 is complete | rewarded'),
(32, 5, 184844, 0, 0, 47, 0, 65451, 66, 0, '', 1, 0, 0, '', 'Magor is at the coast until quest 65451 is complete | rewarded'),
(32, 5, 184858, 0, 0, 47, 0, 65453, 66, 0, '', 1, 0, 0, '', 'Cindrethresh is at the coast until quest 65453 is complete | rewarded'),
(32, 5, 193366, 0, 0, 47, 0, 65452, 66, 0, '', 0, 0, 0, '', 'Naleidea is at the embassy once quest 65452 is complete | rewarded'),
(32, 5, 187236, 0, 0, 47, 0, 65451, 66, 0, '', 0, 0, 0, '', 'Magor is at the embassy once quest 65451 is complete | rewarded'),
(32, 5, 187235, 0, 0, 47, 0, 65453, 66, 0, '', 0, 0, 0, '', 'Cindrethresh is at the embassy once quest 65453 is complete | rewarded');
