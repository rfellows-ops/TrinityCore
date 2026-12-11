-- Exile's Reach, Horde: Dungeon: Darkmaul Citadel (59984) and An End to Beginnings (59985). Safe to run again.
-- Needs the C++ scripts in ExilesReach/DarkmaulCitadel. Positions come from the quest map markers, not from a packet capture.
SET @GUID := 1990300000; -- our own spawns: creature +21..+23, areatrigger +4
SET @ATCP := 1990300;    -- areatrigger template and create properties +4

-- The way in: the portal object is spawned already, but it stands behind a door that doesn't open and nothing happens at it
DELETE FROM `areatrigger_template` WHERE `IsCustom`=1 AND `Id`=@ATCP+4;
INSERT INTO `areatrigger_template` (`Id`, `IsCustom`, `Flags`) VALUES (@ATCP+4, 1, 1);
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom`=1 AND `AreaTriggerId`=@ATCP+4;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`, `IsCustom`, `ActionType`, `ActionParam`, `TargetType`) VALUES
(@ATCP+4, 1, 2, 100096, 5);
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom`=1 AND `Id`=@ATCP+4;
INSERT INTO `areatrigger_create_properties` (`Id`, `IsCustom`, `AreaTriggerId`, `IsAreatriggerCustom`, `Shape`, `ShapeData0`, `ShapeData1`, `ShapeData2`, `ShapeData3`, `ShapeData4`, `ShapeData5`) VALUES
(@ATCP+4, 1, @ATCP+4, 1, 1, 14, 8, 10, 14, 8, 10); -- reaches out past the closed door (part of the map) that the portal stands behind
DELETE FROM `areatrigger` WHERE `SpawnId`=@GUID+4;
INSERT INTO `areatrigger` (`SpawnId`, `AreaTriggerCreatePropertiesId`, `IsCustom`, `MapId`, `SpawnDifficulties`, `PosX`, `PosY`, `PosZ`, `Orientation`, `Comment`) VALUES
(@GUID+4, @ATCP+4, 1, 2175, '0', 733.179, -1802.69, 191.606, 4.42, 'Exiles Reach - Darkmaul Citadel - Entrance');

-- Boss
UPDATE `creature_template` SET `ScriptName`='boss_kalecgos_darkmaul' WHERE `entry`=156501;

-- Quest givers
DELETE FROM `creature_queststarter` WHERE `quest` IN (59984, 59985);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(167183, 59984, 0),
(167675, 59985, 0);
DELETE FROM `quest_template_addon` WHERE `ID`=59985;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (59985, 59984);

-- NPCs: Thrall (hands out 59985), Kalecgos inside the dungeon, at the citadel and in the Dragon Isles
UPDATE `creature_template` SET `faction`=2361, `npcflag`=2 WHERE `entry`=167675;
UPDATE `creature_template` SET `faction`=35, `npcflag`=1, `AIName`='SmartAI' WHERE `entry` IN (244341, 244389);
UPDATE `creature_template` SET `faction`=35, `npcflag`=2 WHERE `entry`=244496;

DELETE FROM `creature` WHERE `guid` BETWEEN @GUID+21 AND @GUID+23;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
(@GUID+21, 167675, 2175, '0', 713, -1857, 187, 1.2, 10, 0),
(@GUID+22, 244389, 2175, '0', 708, -1855, 187, 1.2, 10, 0),
(@GUID+23, 244496, 2444, '0', 3880, -1828, 2.8, 2.1, 10, 0);

-- Talking to Kalecgos: credit and the trip out. The Alliance version of the dungeon quest credits Captain Garrick instead.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (244341, 244389) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `action_type`, `action_param1`, `target_type`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(244341, 0, 0, 0, 64, 100, 33, 167663, 7, 0, 0, 0, 0, 'Kalecgos - On Gossip Hello - Quest Credit ''Dungeon: Darkmaul Citadel'' (Horde)'),
(244341, 0, 1, 0, 64, 100, 33, 161350, 7, 0, 0, 0, 0, 'Kalecgos - On Gossip Hello - Quest Credit ''Dungeon: Darkmaul Citadel'' (Alliance)'),
(244341, 0, 2, 0, 64, 100, 62, 2175, 7, 721.7, -1838.4, 186.5, 4.327, 'Kalecgos - On Gossip Hello - Teleport to Exile''s Reach'),
(244389, 0, 0, 0, 64, 100, 33, 244389, 7, 0, 0, 0, 0, 'Kalecgos - On Gossip Hello - Quest Credit ''An End to Beginnings'''),
(244389, 0, 1, 0, 64, 100, 62, 2444, 7, 3876, -1821, 3, 5.23, 'Kalecgos - On Gossip Hello - Teleport to the Dragon Isles');

-- Who sees what at the citadel entrance
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND (`SourceEntry` IN (167675, 244389) OR (`SourceEntry`=167633 AND `ConditionValue1`=59984));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 167633, 0, 0, 47, 0, 59984, 66, 0, '', 1, 0, 0, '', 'Shown until quest 59984 is complete'),
(32, 5, 167675, 0, 0, 47, 0, 59984, 66, 0, '', 0, 0, 0, '', 'Shown once quest 59984 is complete'),
(32, 5, 244389, 0, 0, 47, 0, 59984, 66, 0, '', 0, 0, 0, '', 'Shown once quest 59984 is complete');

-- Kalecgos never spawned: his dragon display (114576) has no model info. Copied from the same model at 105921, with a reach that fits its size.
DELETE FROM `creature_model_info` WHERE `DisplayID`=114576;
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `DisplayID_Other_Gender`, `VerifiedBuild`) VALUES
(114576, 19.523, 10, 0, 0);

-- Tunk's loot: his bag and one of his weapons
UPDATE `creature_template_difficulty` SET `LootID`=157300 WHERE `Entry`=157300;
DELETE FROM `creature_loot_template` WHERE `Entry`=157300;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(157300, 0, 178176, 100, 0, 1, 1, 'Tunk - Tunk''s Trunk'),
(157300, 0, 178162, 0, 1, 1, 1, 'Tunk - Tunk''s Whomper'),
(157300, 0, 178163, 0, 1, 1, 1, 'Tunk - Tunk''s Shinguard'),
(157300, 0, 178164, 0, 1, 1, 1, 'Tunk - Tunk''s Needle'),
(157300, 0, 178165, 0, 1, 1, 1, 'Tunk - Tunk''s Tooth'),
(157300, 0, 178166, 0, 1, 1, 1, 'Tunk - Tunk''s Toothpick'),
(157300, 0, 178167, 0, 1, 1, 1, 'Tunk - Tunk''s Lil'' Whomper'),
(157300, 0, 179360, 0, 1, 1, 1, 'Tunk - Tunk''s Tiny Bow');

-- Group Finder entrance
DELETE FROM `lfg_dungeon_template` WHERE `dungeonId`=2043;
INSERT INTO `lfg_dungeon_template` (`dungeonId`, `name`, `position_x`, `position_y`, `position_z`, `orientation`, `requiredItemLevel`, `VerifiedBuild`) VALUES
(2043, 'Darkmaul Citadel', 911.153, -1765.64, 181.19, 3.9, 0, 0);

-- Companions in the dungeon: Breka (tank) and Shuja (healer), at the level of the dungeon
UPDATE `creature_template` SET `faction`=2361, `ScriptName`='npc_darkmaul_breka_grimaxe' WHERE `entry`=167663;
UPDATE `creature_template` SET `faction`=2361, `ScriptName`='npc_darkmaul_shuja_grimaxe' WHERE `entry`=167664;
UPDATE `creature_template_difficulty` SET `ContentTuningID`=1729 WHERE `Entry` IN (167663, 167664);

-- Kalecgos after the fight in his humanoid form: the dragon is too big to be talked to
DELETE FROM `creature_template_model` WHERE `CreatureID`=244341;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(244341, 0, 75614, 1, 1, 0);

-- Gor'groth's loot: one of the items that Ravnyr, the former last boss, used to drop
UPDATE `creature_template_difficulty` SET `LootID`=156814 WHERE `Entry`=156814;
DELETE FROM `creature_loot_template` WHERE `Entry`=156814;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(156814, 0, 178168, 0, 1, 1, 1, 'Gor''groth - Darkmaul Ritual Stone'),
(156814, 0, 178169, 0, 1, 1, 1, 'Gor''groth - Decrepit Dragonscale Drape'),
(156814, 0, 178171, 0, 1, 1, 1, 'Gor''groth - Darkmaul Signet Ring');

-- The client only lets players talk to npcs that have a gossip menu
DELETE FROM `gossip_menu` WHERE `MenuID`=@ATCP+4;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) VALUES (@ATCP+4, 68, 0);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (244341, 244389);
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) VALUES
(244341, @ATCP+4, 0),
(244389, @ATCP+4, 0);

-- Kalecgos outside is there as soon as the dungeon is done (npcs that only appear when a quest is taken can show up late), but only acts for players on 59985
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=244389 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 1, 244389, 0, 0, 47, 0, 59985, 74, 0, '', 0, 0, 0, '', 'Quest 59985 is taken'),
(22, 2, 244389, 0, 0, 47, 0, 59985, 74, 0, '', 0, 0, 0, '', 'Quest 59985 is taken');
