-- Exile's Reach, Horde: To Darkmaul Citadel (59975) and the quests in front of the dungeon. Safe to run again.
-- 59975 -> Right Beneath Their Eyes 59978 -> Like Ogres to the Slaughter 59979 + Catapult Destruction 59980 + Controlling their Stones 59981
-- Not a packet capture: positions come from the quest map markers and the Alliance NPCs.
SET @GUID := 1990300000; -- our own spawns: creature +11..+20, gameobject +11..+13, areatrigger +1..+3
SET @ATCP := 1990300;    -- areatrigger create properties +1..+3

-- Quest givers (the enders already exist)
DELETE FROM `creature_queststarter` WHERE `quest` IN (59975, 59978, 59979, 59980, 59981);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(167212, 59975, 0), -- Thrall, camp
(167596, 59978, 0), -- Thrall, below the citadel
(167632, 59979, 0), -- Breka, citadel
(167630, 59980, 0), -- Shuja, citadel
(167633, 59981, 0); -- Thrall, citadel

-- Order. 59975 also needs the pit (59949): Crenna is part of the plan.
DELETE FROM `quest_template_addon` WHERE `ID` IN (59975, 59978, 59979, 59980, 59981);
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`, `ExclusiveGroup`) VALUES
(59975, 59947, 0, 0),
(59978, 59975, 0, 0),
(59979, 59978, 59984, -59979),
(59980, 59978, 59984, -59979),
(59981, 59978, 59984, -59979);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceEntry`=59975;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(19, 0, 59975, 0, 0, 8, 0, 59949, 0, 0, '', 0, 0, 0, '', 'Quest 59975 is available if quest 59949 is rewarded');

-- NPCs
UPDATE `creature_template` SET `faction`=2361 WHERE `entry` IN (167596, 167597, 167598, 167599, 167630, 167632, 167633, 167183, 167646);
UPDATE `creature_template` SET `npcflag`=2 WHERE `entry` IN (167596, 167630, 167632, 167633, 167183);
UPDATE `creature_template` SET `npcflag`=1, `AIName`='SmartAI' WHERE `entry`=167598;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=167633;
UPDATE `creature_template` SET `faction`=2057, `unit_flags`=`unit_flags`|768 WHERE `entry`=167628; -- Gor'groth, only there to be waved at: immune
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|768 WHERE `entry`=167646; -- captive Thunderwalker

DELETE FROM `creature` WHERE `guid` BETWEEN @GUID+11 AND @GUID+20;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
-- below the citadel, where the Alliance group (156941-156944) stands
(@GUID+11, 167596, 2175, '0', 323.3, -2174.8, 106.3, 0.57, 10, 0),
(@GUID+12, 167597, 2175, '0', 321.3, -2174.0, 106.3, 0.35, 10, 0),
(@GUID+13, 167598, 2175, '0', 324.3, -2176.8, 106.3, 0.29, 10, 0),
(@GUID+14, 167599, 2175, '0', 318.8, -2174.2, 106.1, 1.11, 10, 0),
-- cooking area
(@GUID+15, 167628, 2175, '0', 592, -2055, 160, 4.0, 10, 0),
-- citadel entrance
(@GUID+16, 167633, 2175, '0', 701, -1880, 187, 4.37, 10, 0),
(@GUID+17, 167632, 2175, '0', 709, -1877, 187, 4.37, 10, 0),
(@GUID+18, 167630, 2175, '0', 700, -1884, 187, 4.37, 10, 0),
(@GUID+19, 167646, 2175, '0', 707.5, -1867.5, 187, 4.37, 10, 0), -- Thunderwalker, captive
(@GUID+20, 167183, 2175, '0', 703, -1874, 187, 4.37, 10, 0);     -- Thunderwalker, freed

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry` IN (167596, 167597, 167598, 167599, 167628, 167630, 167632, 167633, 167646, 167183);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 167596, 0, 0, 47, 0, 59975, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59975 is taken'),
(32, 5, 167596, 0, 0, 47, 0, 59978, 64, 0, '', 1, 0, 0, '', 'Shown until quest 59978 is rewarded'),
(32, 5, 167597, 0, 0, 47, 0, 59975, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59975 is taken'),
(32, 5, 167597, 0, 0, 47, 0, 59978, 64, 0, '', 1, 0, 0, '', 'Shown until quest 59978 is rewarded'),
(32, 5, 167598, 0, 0, 47, 0, 59975, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59975 is taken'),
(32, 5, 167598, 0, 0, 47, 0, 59978, 64, 0, '', 1, 0, 0, '', 'Shown until quest 59978 is rewarded'),
(32, 5, 167599, 0, 0, 47, 0, 59975, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59975 is taken'),
(32, 5, 167599, 0, 0, 47, 0, 59978, 64, 0, '', 1, 0, 0, '', 'Shown until quest 59978 is rewarded'),
(32, 5, 167628, 0, 0, 47, 0, 59978, 10, 0, '', 0, 0, 0, '', 'Shown while on quest 59978'),
(32, 5, 167630, 0, 0, 47, 0, 59978, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59978 is taken'),
(32, 5, 167632, 0, 0, 47, 0, 59978, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59978 is taken'),
(32, 5, 167633, 0, 0, 47, 0, 59978, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59978 is taken'),
(32, 5, 167646, 0, 0, 47, 0, 59978, 74, 0, '', 0, 0, 0, '', 'Shown once quest 59978 is taken'),
(32, 5, 167646, 0, 0, 47, 0, 59981, 66, 0, '', 1, 0, 0, '', 'Shown until quest 59981 is complete'),
(32, 5, 167183, 0, 0, 47, 0, 59981, 66, 0, '', 0, 0, 0, '', 'Shown once quest 59981 is complete');

-- 59978: Herbert's disguise (298241), with Meredy's gossip menu. Thrall takes it off again, or the ogres could not be fought.
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=167598;
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES (167598, 24550, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=24550;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15, 24550, 0, 0, 0, 9, 0, 59978, 0, 0, '', 0, 0, 0, '', 'Transform option is shown while on quest 59978'),
(15, 24550, 0, 0, 1, 9, 0, 55981, 0, 0, '', 0, 0, 0, '', 'Transform option is shown while on quest 55981');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (167598, 167633) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `event_param2`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(167598, 0, 0, 1, 62, 100, 24550, 0, 33, 167598, 0, 7, 'Herbert Gloomburst - On Gossip Option 0 Selected - Quest Credit ''Right Beneath Their Eyes'''),
(167598, 0, 1, 2, 61, 100, 0, 0, 134, 298241, 2, 7, 'Herbert Gloomburst - On Link - Invoker casts Ogre Disguise'),
(167598, 0, 2, 0, 61, 100, 0, 0, 72, 0, 0, 7, 'Herbert Gloomburst - On Link - Close Gossip'),
(167633, 0, 0, 0, 20, 100, 59978, 0, 28, 298241, 0, 7, 'Thrall - On Quest ''Right Beneath Their Eyes'' Rewarded - Remove Ogre Disguise');

-- 59978: areas. 17000 also gives 299486 (Around Cooking Area), which the /wave and /dance objectives check.
DELETE FROM `areatrigger_template` WHERE `IsCustom`=0 AND `Id` IN (16996, 17000, 16893);
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`, `VerifiedBuild`) VALUES (16996, 0, 1, 0), (17000, 0, 1, 0), (16893, 0, 1, 0);
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom`=0 AND `AreaTriggerId`=17000;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`, `IsCustom`, `ActionType`, `ActionParam`, `TargetType`) VALUES (17000, 0, 1, 299486, 0);
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom`=1 AND `Id` BETWEEN @ATCP+1 AND @ATCP+3;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Shape`, `ShapeData0`, `ShapeData1`) VALUES
(@ATCP+1, 1, 16996, 0, 0, 20, 20),
(@ATCP+2, 1, 17000, 0, 0, 32, 32),
(@ATCP+3, 1, 16893, 0, 0, 20, 20);
DELETE FROM `areatrigger` WHERE `SpawnId` BETWEEN @GUID+1 AND @GUID+3;
INSERT INTO `areatrigger` (`SpawnId`, `AreaTriggerCreatePropertiesId`, `IsCustom`, `MapId`, `SpawnDifficulties`, `PosX`, `PosY`, `PosZ`, `Orientation`, `Comment`) VALUES
(@GUID+1, @ATCP+1, 1, 2175, '0', 427, -2065, 129, 0, 'Exiles Reach - Right Beneath Their Eyes - Enter Darkmaul Citadel'),
(@GUID+2, @ATCP+2, 1, 2175, '0', 589, -2061, 160, 0, 'Exiles Reach - Right Beneath Their Eyes - Ogre cooking area'),
(@GUID+3, @ATCP+3, 1, 2175, '0', 695, -1897, 185, 0, 'Exiles Reach - Right Beneath Their Eyes - Citadel entrance');

-- 59979: the ogres took two hours to respawn
UPDATE `creature` SET `spawntimesecs`=120 WHERE `map`=2175 AND `id` IN (153238, 153239, 153242, 153581, 153582, 153583, 154103);

-- 59981: the stones drop from Grunk, Wug and Jugnug; killing them also fills the hidden objective (161300) that unlocks the runes
UPDATE `creature_template` SET `KillCredit1`=161300 WHERE `entry` IN (153581, 153582, 153583);
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `Entry` IN (153581, 153582, 153583);
DELETE FROM `creature_loot_template` WHERE `Entry` IN (153581, 153582, 153583);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(153581, 0, 168601, 100, 1, 1, 0, 1, 1, 'Grunk - ward stone'),
(153582, 0, 168600, 100, 1, 1, 0, 1, 1, 'Wug - ward stone'),
(153583, 0, 168599, 100, 1, 1, 0, 1, 1, 'Jugnug - ward stone');
DELETE FROM `gameobject_template_addon` WHERE `entry`=351476;
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`) VALUES (351476, 0, 262144); -- as on the Alliance runestone (339865)
DELETE FROM `gameobject` WHERE `guid` BETWEEN @GUID+11 AND @GUID+13;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `VerifiedBuild`) VALUES
(@GUID+11, 351476, 2175, '0', 712, -1873, 185, 0, 0, 0, 0, 1, 120, 255, 1, 0),
(@GUID+12, 351476, 2175, '0', 710, -1861, 187, 0, 0, 0, 0, 1, 120, 255, 1, 0),
(@GUID+13, 351476, 2175, '0', 701, -1869, 187, 0, 0, 0, 0, 1, 120, 255, 1, 0);

-- 59980: burn the catapults. Lock 3155 gives a 2 second cast; using one puts an invisible stalker (153722) on it that explodes and burns for a minute.
UPDATE `gameobject_template` SET `Data0`=3155, `AIName`='SmartGameObjectAI' WHERE `entry`=351477;
UPDATE `creature_template` SET `faction`=35, `unit_flags`=`unit_flags`|33554432|768, `flags_extra`=`flags_extra`|128, `AIName`='SmartAI' WHERE `entry`=153722;
DELETE FROM `smart_scripts` WHERE (`entryorguid`=351477 AND `source_type`=1) OR (`entryorguid`=153722 AND `source_type`=0);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `comment`) VALUES
(351477, 1, 0, 0, 64, 100, 1, 12, 153722, 3, 60000, 1, 'Catapult - On Use - Summon fire stalker'),
(153722, 0, 0, 1, 54, 100, 0, 11, 46419, 2, 0, 1, 'Catapult fire stalker - On Just Summoned - Cast Cosmetic Explosion'),
(153722, 0, 1, 0, 61, 100, 0, 11, 52855, 2, 0, 1, 'Catapult fire stalker - On Link - Cast Cosmetic Low Poly Fire');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=351477 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 1, 351477, 1, 0, 9, 0, 59980, 0, 0, '', 0, 0, 0, '', 'Catapult only burns for players on quest 59980');

-- 59981: Grunk, Wug and Jugnug kept sleeping or sitting through the fight. Wake them up; their addon puts them back to sleep when they respawn.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (153581, 153582, 153583);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (153581, 153582, 153583) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `event_param1`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `target_type`, `comment`) VALUES
(153581, 0, 0, 1, 4, 100, 0, 28, 246849, 0, 0, 1, 'Grunk - On Aggro - Remove Sleep Zzz'),
(153581, 0, 1, 0, 61, 100, 0, 91, 0, 0, 0, 1, 'Grunk - On Link - Stand up'),
(153582, 0, 0, 0, 4, 100, 0, 91, 0, 0, 0, 1, 'Wug - On Aggro - Stand up'),
(153583, 0, 0, 1, 4, 100, 0, 28, 145953, 0, 0, 1, 'Jugnug - On Aggro - Remove Sleep Zzz'),
(153583, 0, 1, 0, 61, 100, 0, 91, 0, 0, 0, 1, 'Jugnug - On Link - Stand up');
