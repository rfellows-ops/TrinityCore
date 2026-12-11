-- The Waking Shores: Wingrest Embassy. Safe to run again.
-- Where is Wrathion? 69910 -> Excuse the Mess 69911 -> My First Real Emergency! 69912 -> The Djaradin Have Awoken 69914
-- Positions come from the quest map markers, not from a packet capture. The NPC speech is shortened, not retail's.
SET @GUID := 1990300000; -- our own spawns: creature +100..+103, gameobject +31..+33
SET @MENU := 1990307;    -- gossip menu: innkeeper
SET @MENU_TALK := 1990306; -- gossip menu for NPCs that only talk, shared with the other Waking Shores files

DELETE FROM `gossip_menu` WHERE `MenuID`=@MENU_TALK;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@MENU_TALK, 68, 0);

DELETE FROM `gossip_menu` WHERE `MenuID`=@MENU_TALK;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@MENU_TALK, 68, 0);

DELETE FROM `creature_queststarter` WHERE `quest` IN (69911, 69912, 69914);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(193362, 69911, 0),
(193362, 69912, 0),
(193372, 69914, 0);
DELETE FROM `creature_questender` WHERE `quest` IN (69911, 69912, 69914);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(193362, 69911, 0),
(193368, 69912, 0),
(193363, 69914, 0);
DELETE FROM `quest_template_addon` WHERE `ID` IN (69911, 69912, 69914);
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES
(69911, 69910),
(69912, 69911),
(69914, 69912);

-- Ambassador Fastrasz, Wrathion, Majordomo Selistra, and Sendrax at the place where the last quest ends
UPDATE `creature_template` SET `faction`=35, `npcflag`=1|65536, `AIName`='SmartAI' WHERE `entry`=193393;
UPDATE `creature_template` SET `faction`=35, `npcflag`=2 WHERE `entry` IN (193368, 193363);
UPDATE `creature_template` SET `faction`=35, `npcflag`=1|2, `AIName`='SmartAI' WHERE `entry`=193372;
DELETE FROM `creature` WHERE `guid` BETWEEN @GUID+100 AND @GUID+103;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
(@GUID+100, 193393, 2444, '0', 3478, -1436, 93.4, 0.3, 10, 0),
(@GUID+101, 193368, 2444, '0', 3535, -1418, 91.5, 5.5, 10, 0),
(@GUID+102, 193372, 2444, '0', 3536, -1426, 91.5, 0.2, 10, 0),
(@GUID+103, 193363, 2444, '0', 3543, -1431, 91.5, 2.4, 10, 0);

-- Wrathion and Selistra arrive after the flare. Sendrax joins them once they are given orders.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry` IN (193362, 193363, 193368, 193372);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 193368, 0, 0, 47, 0, 69912, 66, 0, '', 0, 0, 0, '', 'Wrathion is shown once quest 69912 is complete | rewarded'),
(32, 5, 193372, 0, 0, 47, 0, 69912, 66, 0, '', 0, 0, 0, '', 'Selistra is shown once quest 69912 is complete | rewarded'),
(32, 5, 193363, 0, 0, 47, 0, 69914, 66, 0, '', 0, 0, 0, '', 'Sendrax is with Wrathion once quest 69914 is complete | rewarded'),
(32, 5, 193362, 0, 0, 47, 0, 69914, 66, 0, '', 1, 0, 0, '', 'Sendrax is at the tower until quest 69914 is complete | rewarded');

-- Excuse the Mess. The log is a quest giver object that gives no quest, so nobody could use it: make it usable on the quest.
UPDATE `gameobject_template` SET `type`=10, `Data0`=2763, `Data1`=69911, `Data3`=3000, `Data20`=1, `AIName`='SmartGameObjectAI' WHERE `entry`=378435;
DELETE FROM `gameobject` WHERE `guid` BETWEEN @GUID+31 AND @GUID+33;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `VerifiedBuild`) VALUES
(@GUID+31, 378435, 2444, '0', 3483, -1430, 93.4, 0, 0, 0, 0, 1, 10, 255, 1, 0),
(@GUID+32, 378437, 2444, '0', 3556, -1376, 97.2, 0, 0, 0, 0, 1, 10, 255, 1, 0), -- casts its own credit
(@GUID+33, 378438, 2444, '0', 3684, -1607, 62.5, 0, 0, 0, 0, 1, 10, 255, 1, 0); -- casts its own credit

DELETE FROM `gossip_menu` WHERE `MenuID`=@MENU;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@MENU, 68, 0);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=@MENU;
INSERT INTO `gossip_menu_option` (`MenuID`, `GossipOptionID`, `OptionID`, `OptionNpc`, `OptionText`, `VerifiedBuild`) VALUES
(@MENU, -19903070, 0, 5, 'Make this inn your home.', 0);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (193393, 193372);
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES
(193393, @MENU, 0),
(193372, @MENU_TALK, 0);

DELETE FROM `creature_text` WHERE `CreatureID` IN (193362, 193372);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `comment`) VALUES
(193362, 0, 0, 'Here goes my emergency signal flare! They will come rushing.', 12, 0, 100, 'Sendrax'),
(193362, 1, 0, 'Look! Wrathion and the majordomo are here!', 12, 0, 100, 'Sendrax'),
(193372, 0, 0, 'We each have a duty before us. By wing or by talon, see it done!', 12, 0, 100, 'Majordomo Selistra');

-- Scripts. Row 0 of Sendrax belongs to Where is Wrathion?
DELETE FROM `smart_scripts` WHERE (`entryorguid` IN (193393, 193372) AND `source_type`=0) OR (`entryorguid`=193362 AND `source_type`=0 AND `id`=1)
    OR (`entryorguid`=378435 AND `source_type`=1) OR (`entryorguid`=19336200 AND `source_type`=9);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `event_param2`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(193393, 0, 0, 0, 64, 100, 0, 0, 33, 193866, 7, 'Ambassador Fastrasz - On Gossip Hello - Quest Credit ''Excuse the Mess'''),
(378435, 1, 0, 0, 64, 100, 0, 0, 33, 193870, 7, 'Embassy Visitor Log - On Gossip Hello - Quest Credit ''Excuse the Mess'''),
(193362, 0, 1, 0, 64, 100, 0, 0, 80, 19336200, 1, 'Sendrax - On Gossip Hello - Run Script'),
(19336200, 9, 0, 0, 0, 100, 0, 0, 33, 193989, 7, 'Sendrax - On Script - Quest Credit ''My First Real Emergency!'''),
(19336200, 9, 1, 0, 0, 100, 0, 0, 1, 0, 7, 'Sendrax - On Script - Say Line 0'),
(19336200, 9, 2, 0, 0, 100, 8000, 8000, 1, 1, 7, 'Sendrax - On Script - Say Line 1'),
(19336200, 9, 3, 0, 0, 100, 0, 0, 33, 194018, 7, 'Sendrax - On Script - Quest Credit ''My First Real Emergency!'''),
(19336200, 9, 4, 0, 0, 100, 0, 0, 33, 193990, 7, 'Sendrax - On Script - Quest Credit ''My First Real Emergency!'''),
(193372, 0, 0, 1, 64, 100, 0, 0, 33, 194042, 7, 'Majordomo Selistra - On Gossip Hello - Quest Credit ''The Djaradin Have Awoken'''),
(193372, 0, 1, 0, 61, 100, 0, 0, 1, 0, 7, 'Majordomo Selistra - On Link - Say Line 0');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry` IN (193362, 193372) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 2, 193362, 0, 0, 47, 0, 69912, 8, 0, '', 0, 0, 0, '', 'Quest 69912 is in progress'),
(22, 1, 193372, 0, 0, 47, 0, 69914, 8, 0, '', 0, 0, 0, '', 'Quest 69914 is in progress');
