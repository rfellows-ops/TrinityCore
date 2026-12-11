-- 59949 Who Lurks in the Pit (Exile's Reach, Horde). Safe to run again.
-- Pieces that already work: Hrun (156900) is spawned; cocoon spell 325524 summons the freed member; spell 312548
-- teleports out of the pit and gives the ride credit. Based on ideas from TrinityCore issue 30200.
SET @QUEST := 59949;
SET @GUID := 1990300000; -- our own spawns: gameobject +1..+5, creature +1

-- Quest: from Lana Jordan at the pit, after Westward Bound. The turn-in (Thrall, 167212) already exists.
DELETE FROM `creature_queststarter` WHERE `id`=167225 AND `quest`=@QUEST;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES (167225, @QUEST, 0);
DELETE FROM `quest_template_addon` WHERE `ID`=@QUEST;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) VALUES (@QUEST, 59948);

-- Cocoons: same places as the Alliance ones (339568)
-- Only usable while on the quest. Its own model (91251) was not visible in game, so it uses the Alliance cocoon's (10461).
UPDATE `gameobject_template` SET `Data1`=@QUEST, `displayId`=10461 WHERE `entry`=350796;
DELETE FROM `gameobject` WHERE `guid` BETWEEN @GUID+1 AND @GUID+5;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT @GUID+(`guid`-8000021), 350796, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, 1, '', NULL, 0 -- state 1 = closed; the Alliance rows say 0 (already opened), which cannot be clicked
FROM `gameobject` WHERE `id`=339568 AND `guid` BETWEEN 8000022 AND 8000026;

-- Each cocoon counts once per player and then disappears for them
DELETE FROM `spawn_tracking_template` WHERE `SpawnTrackingId` BETWEEN 1864798 AND 1864802;
INSERT INTO `spawn_tracking_template` (`SpawnTrackingId`, `MapId`, `PhaseId`, `PhaseGroup`, `PhaseUseFlags`, `VerifiedBuild`) VALUES
(1864798, 2175, 0, 0, 0, 0), (1864799, 2175, 0, 0, 0, 0), (1864800, 2175, 0, 0, 0, 0), (1864801, 2175, 0, 0, 0, 0), (1864802, 2175, 0, 0, 0, 0);
DELETE FROM `spawn_tracking_quest_objective` WHERE `QuestObjectiveId`=397290;
INSERT INTO `spawn_tracking_quest_objective` (`SpawnTrackingId`, `QuestObjectiveId`, `VerifiedBuild`) VALUES
(1864798, 397290, 0), (1864799, 397290, 0), (1864800, 397290, 0), (1864801, 397290, 0), (1864802, 397290, 0);
DELETE FROM `spawn_tracking` WHERE `SpawnTrackingId` BETWEEN 1864798 AND 1864802;
INSERT INTO `spawn_tracking` (`SpawnTrackingId`, `SpawnType`, `SpawnId`, `QuestObjectiveIds`) VALUES
(1864798, 1, @GUID+1, '397290'), (1864799, 1, @GUID+2, '397290'), (1864800, 1, @GUID+3, '397290'), (1864801, 1, @GUID+4, '397290'), (1864802, 1, @GUID+5, '397290');
DELETE FROM `spawn_tracking_state` WHERE `SpawnType`=1 AND `SpawnId` BETWEEN @GUID+1 AND @GUID+5;
INSERT INTO `spawn_tracking_state` (`SpawnType`, `SpawnId`, `State`, `Visible`, `StateSpellVisualId`, `StateAnimId`, `StateAnimKitId`, `StateWorldEffects`)
SELECT 1, @GUID+(`SpawnId`-8000021), `State`, `Visible`, `StateSpellVisualId`, `StateAnimId`, `StateAnimKitId`, `StateWorldEffects`
FROM `spawn_tracking_state` WHERE `SpawnType`=1 AND `SpawnId` BETWEEN 8000022 AND 8000026;

-- The freed members have no faction
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=167244 AND `faction`=0;

-- Crenna Earth-Daughter: next to Hrun's lair (quest map marker), shown once Hrun is dead and until she is ridden
DELETE FROM `creature` WHERE `guid`=@GUID+1;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
(@GUID+1, 167254, 2175, '0', 74, -2134, -30, 1.5, 10, 0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=32 AND `SourceGroup`=5 AND `SourceEntry`=167254;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(32, 5, 167254, 0, 0, 9, 0, 59949, 0, 0, '', 0, 0, 0, '', 'Crenna is shown while on quest 59949'),
(32, 5, 167254, 0, 0, 48, 0, 397291, 0, 1, '', 0, 0, 0, '', 'Crenna is shown once Hrun has been defeated');

-- Riding her: click -> 325531 (plays scene 2491) -> end or cancel of the scene -> 312548 (teleport + credit)
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry`=167254;
INSERT INTO `npc_spellclick_spells` (`npc_entry`, `spell_id`, `cast_flags`, `user_type`) VALUES (167254, 325531, 1, 0);
UPDATE `scene_template` SET `ScriptName`='SmartScene' WHERE `SceneId`=2491;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2491 AND `source_type`=10;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_chance`, `action_type`, `action_param1`, `action_param2`, `target_type`, `comment`) VALUES
(2491, 10, 0, 0, 81, 100, 134, 312548, 2, 7, 'Scene 2491 - On complete - Invoker casts 312548 (teleport, ride credit)'),
(2491, 10, 1, 0, 80, 100, 134, 312548, 2, 7, 'Scene 2491 - On cancel - Invoker casts 312548 (teleport, ride credit)');
