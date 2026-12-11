-- Exile's Reach, Horde: Repair Yourself (85679) and the Harpy Roost chain. Safe to run again.
-- The Harpy Problem 59943 -> Rescue of Herbert 59944 + Harpy Culling 59945 + Purge the Totems 59946 -> Message to Base 59947
-- Quest givers come from the quest map markers and the already spawned NPCs, not from a packet capture.
SET @GUID := 1990300000; -- our own spawns: creature +2 and +3

-- Quest givers: Thrall and Shuja at the camp, Shuja and Bo at the roost. The enders already exist.
DELETE FROM `creature_queststarter` WHERE `quest` IN (85679, 59943, 59944, 59945, 59946, 59947);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(167212, 85679, 0),
(167219, 59943, 0),
(167290, 59944, 0),
(167291, 59945, 0),
(167291, 59946, 0),
(167290, 59947, 0);

-- Order. 59947 needs all three of 59944-59946 (negative exclusive group).
DELETE FROM `quest_template_addon` WHERE `ID` IN (85679, 59943, 59944, 59945, 59946);
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`, `ExclusiveGroup`) VALUES
(85679, 59949, 0, 0),
(59943, 59942, 0, 0),
(59944, 59943, 59947, -59944),
(59945, 59943, 59947, -59944),
(59946, 59943, 59947, -59944);

-- Phases: Shuja leaves the camp (15353) when The Harpy Problem is taken; Shuja and Bo are at the roost (15354) until Message to Base is taken
DELETE FROM `phase_area` WHERE `AreaId`=10424 AND `PhaseId`=15354;
INSERT INTO `phase_area` (`AreaId`, `PhaseId`, `Comment`) VALUES
(10424, 15354, 'Cosmetic - NPE - See Shuja Grimaxe and Bo at Harpy Roost');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup`=15354 AND `SourceEntry`=10424;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup`=15353 AND `SourceEntry`=10424 AND `ConditionValue1`=59943;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(26, 15354, 10424, 0, 0, 47, 0, 59943, 74, 0, '', 0, 0, 0, '', 'Apply Phase 15354 if Quest 59943 is in progress | complete | rewarded'),
(26, 15354, 10424, 0, 0, 47, 0, 59947, 1, 0, '', 0, 0, 0, '', 'Apply Phase 15354 if Quest 59947 is not taken'),
(26, 15353, 10424, 0, 0, 47, 0, 59943, 74, 0, '', 1, 0, 0, '', 'Apply Phase 15353 if Quest 59943 is not in progress | complete | rewarded');

-- Repair Yourself: credit for talking to Jin'hake, with the same "browse your goods" menu as the Alliance quartermaster.
-- Retail gives it for Repair All, but the server has nothing to hook that to from the database.
UPDATE `creature_template` SET `npcflag`=`npcflag`|1, `AIName`='SmartAI' WHERE `entry`=167213;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=167213;
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES (167213, 24885, 0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=167213 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `action_type`, `action_param1`, `target_type`, `comment`) VALUES
(167213, 0, 0, 0, 64, 100, 33, 167213, 7, 'Provisioner Jin''hake - On Gossip Hello - Quest Credit ''Repair Yourself''');

-- Harpy Culling: 20 targets with a two hour respawn is too few for more than one player
UPDATE `creature` SET `spawntimesecs`=120 WHERE `map`=2175 AND `id` IN (152571, 152843, 152998, 156986);

-- The Rescue of Herbert Gloomburst: Bloodbeak in the roost, Herbert back at Shuja's side once Bloodbeak is dead
UPDATE `creature_template` SET `faction`=2361, `npcflag`=2 WHERE `entry`=167182;
DELETE FROM `creature` WHERE `guid` IN (@GUID+2, @GUID+3);
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
(@GUID+2, 167182, 2175, '0', 387, -2433, 126, 5.13, 10, 0),
(@GUID+3, 153964, 2175, '0', 494, -2355, 162, 4.1, 120, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry`=167182;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 167182, 0, 0, 47, 0, 59944, 66, 0, '', 0, 0, 0, '', 'Herbert is shown once quest 59944 is complete | rewarded'),
(32, 5, 167182, 0, 0, 47, 0, 59947, 1, 0, '', 0, 0, 0, '', 'Herbert is shown until quest 59947 is taken');
