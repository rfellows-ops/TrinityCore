-- Flight masters for every flight point that has none. Safe to run again.
-- The flight points, routes and mounts come from the client's TaxiNodes.db2 and TaxiPath.db2; heights from the navmesh.
-- The client data doesn't say which NPC stands where, so these are generic ones instead of retail's.
-- Skipped: hidden or map-edge points, housing, dungeons, Exile's Reach and the Blasted Lands of the Draenor opening.
SET @GUID := 1990310000; -- creature guid = this + TaxiNodes.db2 ID
SET @ENTRY := 1990400;   -- creature entries, +0..+21

DELETE FROM `creature_template` WHERE `entry` BETWEEN @ENTRY AND @ENTRY+29;
DELETE FROM `creature_template_model` WHERE `CreatureID` BETWEEN @ENTRY AND @ENTRY+29;
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `faction`, `npcflag`, `speed_run`, `unit_class`, `unit_flags`, `type`, `VerifiedBuild`) VALUES
(@ENTRY+0, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Dragon Isles */,
(@ENTRY+1, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Shadowlands */,
(@ENTRY+2, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Battle for Azeroth */,
(@ENTRY+3, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Legion */,
(@ENTRY+4, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Draenor */,
(@ENTRY+5, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Pandaria */,
(@ENTRY+6, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Undermine */,
(@ENTRY+7, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Karesh */,
(@ENTRY+8, 'Flight Master', NULL, 35, 8192, 1.14286, 1, 768, 7, 0) /* Midnight */,
(@ENTRY+20, 'Flight Master', NULL, 1732, 8192, 1.14286, 1, 768, 7, 0) /* Alliance */,
(@ENTRY+21, 'Flight Master', NULL, 1735, 8192, 1.14286, 1, 768, 7, 0) /* Horde */;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(@ENTRY+0, 0, 107997, 1, 1, 0),
(@ENTRY+0, 1, 107983, 1, 1, 0),
(@ENTRY+0, 2, 108201, 1, 1, 0),
(@ENTRY+0, 3, 104419, 1, 1, 0),
(@ENTRY+0, 4, 107426, 1, 1, 0),
(@ENTRY+0, 5, 102746, 1, 1, 0),
(@ENTRY+1, 0, 99214, 1, 1, 0),
(@ENTRY+1, 1, 98929, 1, 1, 0),
(@ENTRY+1, 2, 95857, 1, 1, 0),
(@ENTRY+1, 3, 99780, 1, 1, 0),
(@ENTRY+1, 4, 97469, 1, 1, 0),
(@ENTRY+1, 5, 96597, 1, 1, 0),
(@ENTRY+2, 0, 78283, 1, 1, 0),
(@ENTRY+2, 1, 83125, 1, 1, 0),
(@ENTRY+2, 2, 73041, 1, 1, 0),
(@ENTRY+2, 3, 84480, 1, 1, 0),
(@ENTRY+3, 0, 65469, 1, 1, 0),
(@ENTRY+3, 1, 65471, 1, 1, 0),
(@ENTRY+3, 2, 66031, 1, 1, 0),
(@ENTRY+3, 3, 70295, 1, 1, 0),
(@ENTRY+3, 4, 72366, 1, 1, 0),
(@ENTRY+3, 5, 73490, 1, 1, 0),
(@ENTRY+4, 0, 55088, 1, 1, 0),
(@ENTRY+4, 1, 56511, 1, 1, 0),
(@ENTRY+4, 2, 59319, 1, 1, 0),
(@ENTRY+4, 3, 59840, 1, 1, 0),
(@ENTRY+4, 4, 61526, 1, 1, 0),
(@ENTRY+4, 5, 63539, 1, 1, 0),
(@ENTRY+5, 0, 42461, 1, 1, 0),
(@ENTRY+5, 1, 41315, 1, 1, 0),
(@ENTRY+5, 2, 41978, 1, 1, 0),
(@ENTRY+5, 3, 42082, 1, 1, 0),
(@ENTRY+5, 4, 42094, 1, 1, 0),
(@ENTRY+5, 5, 43088, 1, 1, 0),
(@ENTRY+6, 0, 126042, 1, 1, 0),
(@ENTRY+6, 1, 126044, 1, 1, 0),
(@ENTRY+6, 2, 126046, 1, 1, 0),
(@ENTRY+6, 3, 126045, 1, 1, 0),
(@ENTRY+6, 4, 126041, 1, 1, 0),
(@ENTRY+7, 0, 124534, 1, 1, 0),
(@ENTRY+7, 1, 124535, 1, 1, 0),
(@ENTRY+7, 2, 124537, 1, 1, 0),
(@ENTRY+7, 3, 124538, 1, 1, 0),
(@ENTRY+7, 4, 124536, 1, 1, 0),
(@ENTRY+8, 0, 129355, 1, 1, 0),
(@ENTRY+8, 1, 139960, 1, 1, 0),
(@ENTRY+8, 2, 139961, 1, 1, 0),
(@ENTRY+8, 3, 131320, 1, 1, 0),
(@ENTRY+8, 4, 131335, 1, 1, 0),
(@ENTRY+8, 5, 130837, 1, 1, 0),
(@ENTRY+20, 0, 5128, 1, 1, 0),
(@ENTRY+20, 1, 3263, 1, 1, 0),
(@ENTRY+20, 2, 61524, 1, 1, 0),
(@ENTRY+20, 3, 80247, 1, 1, 0),
(@ENTRY+21, 0, 3832, 1, 1, 0),
(@ENTRY+21, 1, 1874, 1, 1, 0),
(@ENTRY+21, 2, 1311, 1, 1, 0),
(@ENTRY+21, 3, 43386, 1, 1, 0);

-- Flight mounts whose model has no data; the server drops such models, and a flight without a mount is refused
INSERT IGNORE INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `DisplayID_Other_Gender`, `VerifiedBuild`) VALUES
(81967, 1, 1.5, 0, 0),
(83285, 1, 1.5, 0, 0),
(88244, 1, 1.5, 0, 0),
(92377, 1, 1.5, 0, 0),
(92588, 1, 1.5, 0, 0),
(95206, 1, 1.5, 0, 0),
(95207, 1, 1.5, 0, 0),
(95208, 1, 1.5, 0, 0),
(95648, 1, 1.5, 0, 0),
(102072, 1, 1.5, 0, 0),
(104863, 1, 1.5, 0, 0),
(105404, 1, 1.5, 0, 0),
(106300, 1, 1.5, 0, 0),
(108024, 1, 1.5, 0, 0),
(110841, 1, 1.5, 0, 0),
(110842, 1, 1.5, 0, 0),
(110843, 1, 1.5, 0, 0),
(112245, 1, 1.5, 0, 0),
(122614, 1, 1.5, 0, 0),
(129626, 1, 1.5, 0, 0),
(129738, 1, 1.5, 0, 0),
(130063, 1, 1.5, 0, 0),
(130093, 1, 1.5, 0, 0),
(138602, 1, 1.5, 0, 0),
(138603, 1, 1.5, 0, 0),
(138606, 1, 1.5, 0, 0),
(141222, 1, 1.5, 0, 0);

DELETE FROM `creature` WHERE `guid` BETWEEN @GUID AND @GUID+9999;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnDifficulties`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `VerifiedBuild`) VALUES
(@GUID+605, 1990420, 0, '0', -7207.71, 3927.85, 15.50, 3.93, 120, 0), -- Voldrin's Hold, Vashj'ir
(@GUID+612, 1990421, 0, '0', -6878.17, 4280.06, 0.10, 3.93, 120, 0), -- Stygian Bounty, Vashj'ir
(@GUID+3106, 1990408, 0, '0', 6782.98, -7873.00, 21.10, 3.93, 120, 0), -- Camp Stonewash, Zul'Aman
(@GUID+3125, 1990408, 0, '0', 11247.30, -4779.42, 80.00, 3.93, 120, 0), -- Terrace of the Sun, Isle of Quel'Danas
(@GUID+3126, 1990408, 0, '0', 3622.58, -6668.68, 327.80, 3.93, 120, 0), -- Torntusk Overlook, Zul'Aman
(@GUID+3127, 1990408, 0, '0', 4393.89, -7653.60, 185.30, 3.93, 120, 0), -- Amani'Zar Village, Zul'Aman
(@GUID+3128, 1990408, 0, '0', 5116.34, -6471.80, 210.50, 3.93, 120, 0), -- Atal'Aman, Zul'Aman
(@GUID+3129, 1990408, 0, '0', 6288.98, -7578.12, 141.90, 3.93, 120, 0), -- Shadebasin Watch, Zul'Aman
(@GUID+3130, 1990408, 0, '0', 6918.64, -7111.97, 229.80, 3.93, 120, 0), -- Witherbark Bluffs, Zul'Aman
(@GUID+3131, 1990408, 0, '0', 8446.32, -4763.72, 49.30, 3.93, 120, 0), -- Sanctum of Light, Silvermoon City
(@GUID+3132, 1990421, 0, '0', 8585.80, -5280.01, 64.70, 3.93, 120, 0), -- The Royal Exchange, Silvermoon City
(@GUID+3133, 1990408, 0, '0', 7340.46, -4058.64, 189.30, 3.93, 120, 0), -- Fairbreeze Village, Eversong Woods
(@GUID+3134, 1990408, 0, '0', 5947.04, -4358.43, 109.10, 3.93, 120, 0), -- Tranquillien, Eversong Woods
(@GUID+3168, 1990408, 0, '0', 6101.52, -12042.80, 152.50, 3.93, 120, 0), -- Tokka's Landing, The Coiled Isle
(@GUID+3190, 1990420, 0, '0', 4514.11, -2778.07, 5.50, 3.93, 120, 0), -- Silverglade Refuge, Eversong Woods
(@GUID+38, 1990421, 1, '0', -1765.64, 3265.89, 5.10, 3.93, 120, 0), -- Shadowprey Village, Desolace
(@GUID+894, 1990421, 870, '0', 1420.57, -485.70, 356.10, 3.93, 120, 0), -- Grookin Hill, Jade Forest
(@GUID+895, 1990405, 870, '0', 1505.71, -1830.13, 246.30, 3.93, 120, 0), -- Dawn's Blossom, Jade Forest
(@GUID+966, 1990420, 870, '0', -305.20, -1760.77, 62.10, 3.93, 120, 0), -- Paw'Don Village, Jade Forest
(@GUID+967, 1990405, 870, '0', 1602.66, -2528.27, 152.70, 3.93, 120, 0), -- The Arboretum, Jade Forest
(@GUID+968, 1990405, 870, '0', 775.25, -2357.96, 121.40, 3.61, 120, 0), -- Jade Temple Grounds, Jade Forest
(@GUID+969, 1990405, 870, '0', 2552.76, -2416.32, 24.20, 3.93, 120, 0), -- Sri-La Village, Jade Forest
(@GUID+970, 1990405, 870, '0', 2402.75, -2097.43, 228.00, 3.93, 120, 0), -- Emperor's Omen, Jade Forest
(@GUID+971, 1990405, 870, '0', 2507.90, -1588.89, 401.20, 3.93, 120, 0), -- Tian Monastery, Jade Forest
(@GUID+972, 1990420, 870, '0', -184.10, -2592.61, 1.30, 3.93, 120, 0), -- Pearlfin Village, Jade Forest
(@GUID+973, 1990421, 870, '0', 2929.16, -507.18, 269.10, 3.93, 120, 0), -- Honeydew Village, Jade Forest
(@GUID+984, 1990405, 870, '0', 545.91, -635.81, 258.40, 3.93, 120, 0), -- Pang's Stead, Valley of the Four Winds
(@GUID+985, 1990405, 870, '0', -219.33, 466.56, 185.90, 3.93, 120, 0), -- Halfhill, Valley of the Four Winds
(@GUID+986, 1990405, 870, '0', -373.68, -645.97, 118.10, 3.93, 120, 0), -- Zhu's Watch, Krasarang Wilds
(@GUID+987, 1990421, 870, '0', -876.28, 173.40, 13.60, 3.93, 120, 0), -- Thunder Cleft, Krasarang Wilds
(@GUID+988, 1990420, 870, '0', -1123.31, -225.75, 31.50, 3.93, 120, 0), -- The Incursion, Krasarang Wilds
(@GUID+989, 1990405, 870, '0', -434.54, 1888.70, 131.70, 3.93, 120, 0), -- Stoneplow, Valley of the Four Winds
(@GUID+990, 1990421, 870, '0', -1683.68, 1592.34, 16.50, 3.93, 120, 0), -- Dawnchaser Retreat, Krasarang Wilds
(@GUID+991, 1990420, 870, '0', -1155.61, 1773.38, 17.20, 4.39, 120, 0), -- Sentinel Basecamp, Krasarang Wilds
(@GUID+992, 1990405, 870, '0', -2080.30, 1485.63, 0.70, 3.93, 120, 0), -- Cradle of Chi-Ji, Krasarang Wilds
(@GUID+993, 1990405, 870, '0', -2502.09, 493.58, 3.20, 3.93, 120, 0), -- Marista, Krasarang Wilds
(@GUID+1017, 1990405, 870, '0', 1692.11, 305.96, 478.70, 3.93, 120, 0), -- Binan Village, Kun-Lai Summit
(@GUID+1018, 1990405, 870, '0', 3506.04, 692.68, 608.60, 3.93, 120, 0), -- Temple of the White Tiger, Kun-Lai Summit
(@GUID+1019, 1990421, 870, '0', 2252.59, 933.57, 481.60, 3.93, 120, 0), -- Eastwind Rest, Kun-Lai Summit
(@GUID+1020, 1990420, 870, '0', 2105.35, 1465.83, 488.10, 3.93, 120, 0), -- Westwind Rest, Kun-Lai Summit
(@GUID+1021, 1990405, 870, '0', 4364.96, 934.12, 110.30, 3.93, 120, 0), -- Zouchin Village, Kun-Lai Summit
(@GUID+1022, 1990405, 870, '0', 3126.52, 1226.28, 654.60, 3.93, 120, 0), -- One Keg, Kun-Lai Summit
(@GUID+1023, 1990405, 870, '0', 2718.43, 2165.31, 589.30, 3.93, 120, 0), -- Kota Basecamp, Kun-Lai Summit
(@GUID+1024, 1990405, 870, '0', 1882.59, 2090.58, 500.90, 3.93, 120, 0), -- Shado-Pan Fallback, Kun-Lai Summit
(@GUID+1025, 1990405, 870, '0', 3153.85, 2679.76, 579.90, 3.93, 120, 0), -- Winter's Blossom, Kun-Lai Summit
(@GUID+1029, 1990405, 870, '0', 786.90, -201.67, 402.70, 3.93, 120, 0), -- Tavern in the Mists, The Veiled Stair
(@GUID+1052, 1990405, 870, '0', 462.54, -98.47, 179.90, 3.93, 120, 0), -- Grassy Cline, Valley of the Four Winds
(@GUID+1053, 1990405, 870, '0', 2365.23, 2996.39, 420.80, 3.93, 120, 0), -- Longying Outpost, Townlong Steppes
(@GUID+1054, 1990405, 870, '0', 1442.72, 2806.49, 302.20, 3.93, 120, 0), -- Gao-Ran Battlefront, Townlong Steppes
(@GUID+1055, 1990405, 870, '0', 1533.73, 3965.70, 227.40, 3.93, 120, 0), -- Rensai's Watchpost, Townlong Steppes
(@GUID+1056, 1990405, 870, '0', 1805.32, 4206.23, 158.30, 3.93, 120, 0), -- Shado-Pan Garrison, Townlong Steppes
(@GUID+1057, 1990420, 870, '0', 898.45, 336.35, 506.40, 3.93, 120, 0), -- Shrine of Seven Stars, Vale of Eternal Blossoms
(@GUID+1058, 1990421, 870, '0', 1582.16, 896.17, 473.80, 3.93, 120, 0), -- Shrine of Two Moons, Vale of Eternal Blossoms
(@GUID+1070, 1990405, 870, '0', 174.66, 3154.25, 216.10, 3.93, 120, 0), -- Klaxxi'vess, Dread Wastes
(@GUID+1071, 1990405, 870, '0', -1084.21, 3138.19, 1.40, 3.93, 120, 0), -- Soggy's Gamble, Dread Wastes
(@GUID+1072, 1990405, 870, '0', 984.68, 3453.86, 256.90, 3.93, 120, 0), -- The Sunset Brewgarden, Dread Wastes
(@GUID+1073, 1990405, 870, '0', 613.37, 2127.03, 368.30, 3.93, 120, 0), -- Serpent's Spine, Vale of Eternal Blossoms
(@GUID+1080, 1990405, 870, '0', 467.86, -1556.56, 155.20, 3.93, 120, 0), -- Serpent's Overlook, Jade Forest
(@GUID+1090, 1990405, 870, '0', -568.40, 3861.79, 1.00, 3.93, 120, 0), -- The Briny Muck, Dread Wastes
(@GUID+1115, 1990420, 870, '0', 236.41, 2200.03, 271.80, 3.93, 120, 0), -- The Lion's Redoubt, Dread Wastes
(@GUID+1117, 1990421, 870, '0', 2125.15, 2586.93, 542.50, 3.93, 120, 0), -- Serpent's Spine, Kun-Lai Summit
(@GUID+1190, 1990420, 870, '0', -1193.56, -1193.70, 37.21, 0.00, 120, 0), -- Lion's Landing, Krasarang Wilds
(@GUID+1195, 1990421, 870, '0', -1750.19, 2494.02, 33.20, 3.93, 120, 0), -- Domination Point, Krasarang Wilds
(@GUID+1221, 1990420, 870, '0', 5755.76, 1257.55, 2.00, 3.93, 120, 0), -- Beeble's Wreck, Isle Of Giants
(@GUID+1222, 1990421, 870, '0', 5801.64, 1082.57, 1.40, 3.93, 120, 0), -- Bozzle's Wreck, Isle Of Giants
(@GUID+1293, 1990420, 870, '0', -899.37, -4637.12, 5.10, 3.93, 120, 0), -- Tushui Landing, Timeless Isle
(@GUID+1294, 1990421, 870, '0', -402.95, -4606.56, 4.40, 3.93, 120, 0), -- Huojin Landing, Timeless Isle
(@GUID+1381, 1990420, 1116, '0', 920.26, -790.36, -28.60, 3.93, 120, 0), -- Embaari Village, Shadowmoon Valley
(@GUID+1382, 1990420, 1116, '0', 197.24, -457.20, -3.60, 3.93, 120, 0), -- Twilight Glade, Shadowmoon Valley
(@GUID+1383, 1990420, 1116, '0', 604.70, -1708.45, 26.80, 3.93, 120, 0), -- Path of the Light, Shadowmoon Valley
(@GUID+1384, 1990404, 1116, '0', 1528.38, -786.89, 43.60, 3.93, 120, 0), -- Exile's Rise, Shadowmoon Valley
(@GUID+1386, 1990421, 1116, '0', 5990.68, 6182.86, 70.40, 3.93, 120, 0), -- Wor'gol, Frostfire Ridge
(@GUID+1387, 1990421, 1116, '0', 6756.56, 6014.54, 250.20, 3.93, 120, 0), -- Bladespire Citadel, Frostfire Ridge
(@GUID+1388, 1990421, 1116, '0', 7881.57, 5562.17, 111.40, 3.93, 120, 0), -- Throm'Var, Frostfire Ridge
(@GUID+1389, 1990404, 1116, '0', 7401.45, 4360.41, 126.80, 3.93, 120, 0), -- Bloodmaul Slag Mines, Frostfire Ridge
(@GUID+1390, 1990421, 1116, '0', 6159.56, 5054.44, 134.90, 3.93, 120, 0), -- Stonefang Outpost, Frostfire Ridge
(@GUID+1395, 1990421, 1116, '0', 5791.57, 2396.89, 201.50, 3.93, 120, 0), -- Thunder Pass, Frostfire Ridge
(@GUID+1396, 1990421, 1116, '0', 6602.00, 4344.55, 91.50, 3.93, 120, 0), -- Darkspear's Edge, Frostfire Ridge
(@GUID+1408, 1990421, 1116, '0', 5358.23, -3940.24, 33.10, 3.93, 120, 0), -- Warspear, Ashran
(@GUID+1432, 1990421, 1116, '0', 5580.94, 4566.84, 137.40, 3.93, 120, 0), -- Frostwall Garrison, Frostfire Ridge
(@GUID+1440, 1990404, 1116, '0', 3420.78, 1042.15, 178.50, 3.93, 120, 0), -- Zangarra, Talador
(@GUID+1441, 1990421, 1116, '0', 4010.86, 2168.87, 120.10, 3.93, 120, 0), -- Frostwolf Overlook, Talador
(@GUID+1442, 1990421, 1116, '0', 5817.51, 1306.34, 109.70, 3.93, 120, 0), -- Beastwatch, Gorgrond
(@GUID+1443, 1990421, 1116, '0', 3260.83, 1611.27, 162.60, 3.93, 120, 0), -- Vol'jin's Pride, Talador
(@GUID+1445, 1990421, 1116, '0', 2810.79, 2527.74, 121.20, 3.93, 120, 0), -- Durotan's Grasp, Talador
(@GUID+1447, 1990420, 1116, '0', 3578.81, 1671.40, 173.20, 3.93, 120, 0), -- Fort Wrynn (Alliance), Talador
(@GUID+1448, 1990420, 1116, '0', 3409.73, 2064.00, 161.40, 3.93, 120, 0), -- Redemption Rise, Talador
(@GUID+1450, 1990404, 1116, '0', 2729.16, 2779.00, 243.30, 3.93, 120, 0), -- Shattrath City, Talador
(@GUID+1451, 1990420, 1116, '0', 2173.82, 1061.22, 112.90, 3.93, 120, 0), -- Anchorite's Sojourn, Talador
(@GUID+1452, 1990404, 1116, '0', 1380.40, 3320.52, 137.90, 3.93, 120, 0), -- Retribution Point, Talador
(@GUID+1453, 1990420, 1116, '0', 1698.50, 2563.35, 134.00, 3.93, 120, 0), -- Exarch's Refuge, Talador
(@GUID+1454, 1990421, 1116, '0', 1733.09, 2583.53, 133.90, 3.93, 120, 0), -- Exarch's Refuge, Talador
(@GUID+1462, 1990404, 1116, '0', 2160.65, 1636.47, 132.40, 3.93, 120, 0), -- Terokkar Refuge, Talador
(@GUID+1467, 1990420, 1116, '0', 130.57, -1553.75, 31.80, 3.93, 120, 0), -- The Draakorium, Shadowmoon Valley
(@GUID+1468, 1990420, 1116, '0', 1242.20, -1664.43, 44.90, 3.93, 120, 0), -- Elodor (Alliance), Shadowmoon Valley
(@GUID+1475, 1990404, 1116, '0', -797.67, -669.42, 107.40, 3.93, 120, 0), -- Socrethar's Rise, Shadowmoon Valley
(@GUID+1476, 1990420, 1116, '0', 1868.56, 221.47, 77.60, 3.93, 120, 0), -- Lunarfall (Alliance), Shadowmoon Valley
(@GUID+1487, 1990421, 1116, '0', -366.20, 2287.55, 34.10, 3.93, 120, 0), -- Axefall, Spires of Arak
(@GUID+1493, 1990420, 1116, '0', -1115.45, 2318.97, 2.70, 3.93, 120, 0), -- Southport, Spires of Arak
(@GUID+1502, 1990404, 1116, '0', 3042.78, 4785.08, 128.30, 3.93, 120, 0), -- The Ring of Trials, Nagrand
(@GUID+1503, 1990404, 1116, '0', 3920.79, 5133.45, 63.20, 3.93, 120, 0), -- Throne of the Elements, Nagrand
(@GUID+1504, 1990421, 1116, '0', 3237.73, 4586.55, 145.10, 3.93, 120, 0), -- Wor'var, Nagrand
(@GUID+1505, 1990421, 1116, '0', 3104.81, 6502.38, 18.20, 3.93, 120, 0), -- Riverside Post, Nagrand
(@GUID+1506, 1990420, 1116, '0', 2596.25, 5702.63, 101.10, 3.93, 120, 0), -- Telaari Station, Nagrand
(@GUID+1507, 1990420, 1116, '0', 3386.17, 5757.58, 39.40, 3.93, 120, 0), -- Yrel's Watch, Nagrand
(@GUID+1508, 1990404, 1116, '0', -396.99, 1882.12, 51.70, 3.93, 120, 0), -- Veil Terokk, Spires of Arak
(@GUID+1509, 1990404, 1116, '0', -333.45, 928.62, 75.80, 3.93, 120, 0), -- Talon Watch, Spires of Arak
(@GUID+1510, 1990404, 1116, '0', -1577.14, 995.09, 8.50, 3.93, 120, 0), -- Pinchwhistle Gearworks, Spires of Arak
(@GUID+1511, 1990420, 1116, '0', 4554.27, 1276.56, 144.90, 3.93, 120, 0), -- Bastion Rise, Gorgrond
(@GUID+1512, 1990421, 1116, '0', 4643.62, 1190.07, 137.20, 3.93, 120, 0), -- Bastion Rise, Gorgrond
(@GUID+1513, 1990404, 1116, '0', 389.54, 2444.73, 20.20, 3.93, 120, 0), -- Apexis Excavation, Spires of Arak
(@GUID+1514, 1990421, 1116, '0', 4839.63, 1689.55, 149.30, 3.93, 120, 0), -- Evermorn Springs, Gorgrond
(@GUID+1515, 1990404, 1116, '0', 130.62, 1546.63, -1.10, 3.93, 120, 0), -- Crow's Crook, Spires of Arak
(@GUID+1518, 1990420, 1116, '0', 6458.10, -172.75, 120.30, 3.93, 120, 0), -- Wildwood Wash, Gorgrond
(@GUID+1519, 1990420, 1116, '0', 6354.58, 748.23, 117.00, 3.93, 120, 0), -- Highpass, Gorgrond
(@GUID+1520, 1990404, 1116, '0', 6595.43, 1318.04, 65.00, 3.93, 120, 0), -- Breaker's Crown, Gorgrond
(@GUID+1523, 1990420, 1116, '0', 5414.85, 1273.05, 101.50, 3.93, 120, 0), -- Deeproot, Gorgrond
(@GUID+1524, 1990404, 1116, '0', 8488.15, 1546.24, 79.40, 3.93, 120, 0), -- Iron Docks, Gorgrond
(@GUID+1528, 1990420, 1116, '0', 5726.26, 2165.64, 158.10, 3.93, 120, 0), -- Iron Siegeworks, Frostfire Ridge
(@GUID+1529, 1990404, 1116, '0', -972.12, -1737.30, 3.10, 3.93, 120, 0), -- Darktide Roost, Shadowmoon Valley
(@GUID+1539, 1990404, 1116, '0', 7598.20, 1831.05, 79.50, 3.93, 120, 0), -- Skysea Ridge, Gorgrond
(@GUID+1556, 1990420, 1116, '0', 408.04, -2447.73, 99.50, 4.25, 120, 0), -- Tranquil Court, Shadowmoon Valley
(@GUID+1559, 1990421, 1116, '0', 5832.86, 3006.09, 183.60, 3.93, 120, 0), -- Wolf's Stand, Frostfire Ridge
(@GUID+1568, 1990404, 1116, '0', 7095.60, 406.74, 112.00, 3.93, 120, 0), -- Everbloom Wilds, Gorgrond
(@GUID+1569, 1990404, 1116, '0', 678.42, 703.44, 114.50, 3.93, 120, 0), -- Akeeta's Hovel, Shadowmoon Valley
(@GUID+1572, 1990404, 1116, '0', 3763.26, 6432.15, 21.80, 3.93, 120, 0), -- Rilzit's Holdfast, Nagrand
(@GUID+1573, 1990404, 1116, '0', 2055.66, 6509.39, 33.00, 3.93, 120, 0), -- Nivek's Overlook, Nagrand
(@GUID+1574, 1990404, 1116, '0', 3678.04, 5778.19, 46.00, 3.93, 120, 0), -- Joz's Rylaks, Nagrand
(@GUID+1580, 1990404, 1116, '0', 8020.09, -558.49, 155.30, 3.93, 120, 0), -- Everbloom Overlook, Gorgrond
(@GUID+1620, 1990420, 1116, '0', 3877.22, -1309.72, 91.40, 3.93, 120, 0), -- Lion's Watch, Tanaan Jungle
(@GUID+1621, 1990421, 1116, '0', 4309.91, -1463.31, 79.40, 3.93, 120, 0), -- Vol'mar, Tanaan Jungle
(@GUID+1643, 1990404, 1116, '0', 4571.44, 337.05, 221.80, 3.93, 120, 0), -- Aktar's Post, Tanaan Jungle
(@GUID+1644, 1990421, 1116, '0', 3981.30, 1218.62, 164.10, 3.93, 120, 0), -- The Iron Front, Tanaan Jungle
(@GUID+1645, 1990420, 1116, '0', 4076.97, 1185.75, 161.40, 3.93, 120, 0), -- The Iron Front, Tanaan Jungle
(@GUID+1646, 1990404, 1116, '0', 3477.28, -760.55, 41.70, 3.93, 120, 0), -- Vault of the Earth, Tanaan Jungle
(@GUID+1647, 1990404, 1116, '0', 4459.54, -572.69, 49.90, 3.93, 120, 0), -- Malo's Lookout, Tanaan Jungle
(@GUID+1648, 1990404, 1116, '0', 3730.38, 159.93, 56.50, 3.93, 120, 0), -- Sha'naari Refuge, Tanaan Jungle
(@GUID+1613, 1990403, 1220, '0', 578.40, 6646.03, 58.90, 3.93, 120, 0), -- Azurewing Repose, Azsuna
(@GUID+1615, 1990403, 1220, '0', 1408.08, 7142.70, 61.70, 3.93, 120, 0), -- Challiane's Terrace, Azsuna
(@GUID+1673, 1990403, 1220, '0', 2301.88, 6579.66, 142.50, 3.93, 120, 0), -- Lorlathil, Val'sharah
(@GUID+1713, 1990403, 1220, '0', 2816.29, 7277.82, 22.30, 3.93, 120, 0), -- Bradensbrook, Val'sharah
(@GUID+1719, 1990403, 1220, '0', 4158.51, 4376.45, 768.70, 3.93, 120, 0), -- Thunder Totem, Highmountain
(@GUID+1738, 1990421, 1220, '0', 2887.65, 2424.61, 242.80, 3.93, 120, 0), -- Cullen's Post, Stormheim
(@GUID+1739, 1990421, 1220, '0', 2357.72, 1872.09, 25.20, 3.93, 120, 0), -- Dreadwake's Landing, Stormheim
(@GUID+1741, 1990421, 1220, '0', 3989.54, 2916.29, 241.70, 3.93, 120, 0), -- Forsaken Foothold, Stormheim
(@GUID+1742, 1990403, 1220, '0', 3207.59, 1517.58, 181.30, 3.93, 120, 0), -- Valdisdall, Stormheim
(@GUID+1744, 1990420, 1220, '0', 2865.93, 851.17, 78.10, 3.93, 120, 0), -- Greywatch, Stormheim
(@GUID+1745, 1990420, 1220, '0', 2706.49, 2862.23, 309.50, 3.93, 120, 0), -- Lorna's Watch, Stormheim
(@GUID+1747, 1990420, 1220, '0', 3219.60, 3081.92, 440.70, 3.93, 120, 0), -- Skyfire Triage Camp, Stormheim
(@GUID+1753, 1990403, 1220, '0', 4835.93, 3969.37, 832.20, 3.93, 120, 0), -- Skyhorn, Highmountain
(@GUID+1754, 1990403, 1220, '0', 5118.11, 4984.16, 753.00, 3.93, 120, 0), -- The Witchwood, Highmountain
(@GUID+1755, 1990403, 1220, '0', 5110.33, 5572.61, 119.40, 3.93, 120, 0), -- Felbane Camp, Highmountain
(@GUID+1756, 1990403, 1220, '0', 6468.84, 4729.99, 13.70, 3.93, 120, 0), -- Shipwreck Cove, Highmountain
(@GUID+1758, 1990403, 1220, '0', 2973.69, 4345.46, 653.00, 3.93, 120, 0), -- Obsidian Overlook, Highmountain
(@GUID+1759, 1990403, 1220, '0', 3007.72, 3670.47, 1386.50, 3.93, 120, 0), -- Ironhorn Enclave, Highmountain
(@GUID+1760, 1990403, 1220, '0', 4636.29, 5341.42, 849.40, 3.93, 120, 0), -- Trueshot Lodge, Highmountain
(@GUID+1761, 1990403, 1220, '0', 5615.40, 3587.03, 237.10, 3.93, 120, 0), -- Prepfoot, Highmountain
(@GUID+1764, 1990403, 1220, '0', 3096.06, 5809.21, 301.00, 3.93, 120, 0), -- Starsong Refuge, Val'sharah
(@GUID+1766, 1990403, 1220, '0', 2843.79, 6484.29, 206.90, 3.93, 120, 0), -- Garden of the Moon, Val'sharah
(@GUID+1767, 1990403, 1220, '0', 4485.46, 4845.29, 662.60, 3.93, 120, 0), -- Nesingwary's Retreat, Highmountain
(@GUID+1774, 1990403, 1220, '0', -858.83, 4297.95, 745.80, 3.93, 120, 0), -- Dalaran
(@GUID+1777, 1990403, 1220, '0', 3855.55, 5152.59, 644.70, 3.93, 120, 0), -- Sylvan Falls, Highmountain
(@GUID+1778, 1990403, 1220, '0', 3893.95, 3502.18, 800.90, 3.93, 120, 0), -- Stonehoof Watch, Highmountain
(@GUID+1815, 1990403, 1220, '0', 4076.32, 7227.45, 51.70, 3.93, 120, 0), -- The Dreamgrove, Val'sharah (Druids Only)
(@GUID+1837, 1990403, 1220, '0', -1401.63, 6658.86, 12.70, 3.93, 120, 0), -- Wardens' Redoubt, Azsuna
(@GUID+1855, 1990403, 1220, '0', 4766.52, -185.00, 17.40, 3.93, 120, 0), -- Shield's Rest, Stormheim
(@GUID+1856, 1990403, 1220, '0', -543.19, 3003.78, 40.70, 3.93, 120, 0), -- Vengeance Point, Broken Shore
(@GUID+1857, 1990403, 1220, '0', 3837.61, 2018.12, 244.30, 3.93, 120, 0), -- Stormtorn Foothills, Stormheim
(@GUID+1858, 1990403, 1220, '0', 1617.52, 4759.86, 138.90, 3.93, 120, 0), -- Meredil, Suramar
(@GUID+1859, 1990403, 1220, '0', 556.04, 5630.88, 80.20, 3.93, 120, 0), -- Felblaze Ingress, Azsuna
(@GUID+1860, 1990403, 1220, '0', -1802.72, 6419.63, 179.00, 3.93, 120, 0), -- Watchers' Aerie, Azsuna
(@GUID+1861, 1990403, 1220, '0', -226.44, 7735.70, 139.40, 3.93, 120, 0), -- Illidari Perch, Azsuna
(@GUID+1862, 1990403, 1220, '0', -1435.43, 1164.24, 275.50, 3.93, 120, 0), -- Acherus: The Ebon Hold
(@GUID+1863, 1990403, 1220, '0', 1799.35, 1818.70, 298.60, 3.93, 120, 0), -- Hafr Fjall, Stormheim
(@GUID+1870, 1990403, 1220, '0', -3360.32, 4825.01, 17.00, 3.93, 120, 0), -- Eye of Azshara, Azsuna
(@GUID+1879, 1990403, 1220, '0', 1895.30, 3094.55, 221.60, 3.93, 120, 0), -- Crimson Thicket, Suramar
(@GUID+1880, 1990403, 1220, '0', 2270.80, 5243.59, 113.50, 3.93, 120, 0), -- Irongrove Retreat, Suramar
(@GUID+1885, 1990403, 1220, '0', 2525.94, 8176.86, 12.60, 3.93, 120, 0), -- Gloaming Reef, Val'sharah
(@GUID+1941, 1990403, 1220, '0', -1645.68, 3180.64, 136.20, 3.93, 120, 0), -- Deliverance Point, Broken Shore
(@GUID+1942, 1990403, 1220, '0', -1223.51, 2197.23, 1.30, 3.93, 120, 0), -- Aalgen Point, Broken Shore
(@GUID+1953, 1990421, 1642, '0', 795.24, 1402.74, 20.00, 3.93, 120, 0), -- Zul'jan, Nazmir
(@GUID+1954, 1990421, 1642, '0', 2027.87, 1338.53, 17.00, 3.93, 120, 0), -- Zo'bal Ruins, Nazmir
(@GUID+1955, 1990421, 1642, '0', 2009.54, -77.64, 1.80, 3.93, 120, 0), -- Gloom Hollow, Nazmir
(@GUID+1956, 1990421, 1642, '0', 2598.88, -846.69, 2.60, 3.93, 120, 0), -- Forlorn Ruins, Nazmir
(@GUID+1957, 1990421, 1642, '0', -1948.78, 746.28, 54.10, 3.93, 120, 0), -- Port of Zandalar, Zuldazar
(@GUID+1959, 1990421, 1642, '0', -1033.98, 758.60, 435.60, 3.93, 120, 0), -- The Great Seal
(@GUID+1965, 1990402, 1642, '0', 384.02, 106.04, 240.20, 3.93, 120, 0), -- Nesingwary's Gameland, Zuldazar
(@GUID+1966, 1990421, 1642, '0', -1044.32, 21.17, 281.10, 3.93, 120, 0), -- Warbeast Kraal, Zuldazar
(@GUID+1974, 1990421, 1642, '0', -2690.84, 1917.12, 39.00, 3.93, 120, 0), -- Xibala, Zuldazar
(@GUID+1975, 1990421, 1642, '0', 514.45, -833.22, 26.90, 3.93, 120, 0), -- Zeb'ahari, Zuldazar
(@GUID+2009, 1990421, 1642, '0', -2020.55, 1631.16, 53.00, 3.93, 120, 0), -- Warport Rastari, Zuldazar
(@GUID+2012, 1990420, 1642, '0', -2650.84, 2274.02, 14.10, 3.93, 120, 0), -- Xibala, Zuldazar
(@GUID+2027, 1990421, 1642, '0', -1130.62, 1501.70, 420.50, 3.93, 120, 0), -- Temple of the Prophet, Zuldazar
(@GUID+2045, 1990421, 1642, '0', -102.02, 1504.48, 398.00, 3.93, 120, 0), -- Garden of the Loa, Zuldazar
(@GUID+2046, 1990421, 1642, '0', -637.65, 1808.09, 664.10, 3.93, 120, 0), -- Atal'Dazar, Zuldazar
(@GUID+2061, 1990421, 1642, '0', -622.59, 717.30, 234.80, 3.93, 120, 0), -- The Sliver, Zuldazar
(@GUID+2075, 1990402, 1642, '0', -2301.23, -250.87, 1.80, 3.93, 120, 0), -- Seeker's Outpost, Zuldazar
(@GUID+2076, 1990402, 1642, '0', -957.61, -1056.67, 26.30, 3.93, 120, 0), -- Atal'Gral, Zuldazar
(@GUID+2078, 1990420, 1642, '0', 2081.33, 178.22, 5.10, 3.93, 120, 0), -- Fort Victory, Nazmir
(@GUID+2080, 1990420, 1642, '0', 1312.31, 1649.50, 41.20, 3.93, 120, 0), -- Grimwatt's Crash, Nazmir
(@GUID+2110, 1990420, 1642, '0', 2780.29, 4188.96, 10.20, 3.93, 120, 0), -- Shatterstone Harbor, Vol'dun
(@GUID+2111, 1990421, 1642, '0', 2740.18, 3471.90, 66.00, 4.71, 120, 0), -- Vorrik's Sanctum, Vol'dun
(@GUID+2112, 1990420, 1642, '0', 2625.35, 3040.17, 82.50, 3.93, 120, 0), -- Vulture's Nest, Vol'dun
(@GUID+2114, 1990420, 1642, '0', 530.71, 3985.06, 2.30, 3.93, 120, 0), -- Deadwood Cove, Vol'dun
(@GUID+2117, 1990421, 1642, '0', 2097.05, 2810.83, 56.50, 3.93, 120, 0), -- Vulpera Hideaway, Vol'dun
(@GUID+2118, 1990421, 1642, '0', 286.26, 3031.71, 189.50, 3.93, 120, 0), -- Temple of Akunda, Vol'dun
(@GUID+2119, 1990402, 1642, '0', 2050.03, 4808.86, 74.00, 3.93, 120, 0), -- Sanctuary of the Devoted, Vol'dun
(@GUID+2120, 1990402, 1642, '0', 3355.13, 2478.13, 44.30, 3.93, 120, 0), -- Tortaka Refuge, Vol'dun
(@GUID+2126, 1990402, 1642, '0', -288.77, -279.04, 260.00, 3.93, 120, 0), -- Scaletrader Post, Zuldazar
(@GUID+2143, 1990421, 1642, '0', 887.00, 3700.93, 64.40, 3.93, 120, 0), -- Scorched Sands Outpost, Vol'dun
(@GUID+2144, 1990421, 1642, '0', 1561.94, 3779.53, 38.10, 3.93, 120, 0), -- Goldtusk Inn, Vol'dun
(@GUID+2145, 1990420, 1642, '0', -17.94, 1001.86, 201.40, 3.93, 120, 0), -- Verdant Hollow, Zuldazar
(@GUID+2147, 1990420, 1642, '0', -1695.42, -860.75, 24.20, 3.93, 120, 0), -- Castaway Encampment, Zuldazar
(@GUID+2148, 1990420, 1642, '0', -148.21, 1913.95, 452.40, 3.93, 120, 0), -- Mugamba Overlook, Zuldazar
(@GUID+2153, 1990420, 1642, '0', -1291.62, 261.45, 280.80, 3.93, 120, 0), -- Mistvine Ledge, Zuldazar
(@GUID+2157, 1990420, 1642, '0', -694.91, 1944.74, 715.20, 3.93, 120, 0), -- Veiled Grotto, Zuldazar
(@GUID+2161, 1990420, 1642, '0', 2801.25, 776.20, 7.00, 3.93, 120, 0), -- Redfield's Watch, Nazmir
(@GUID+2164, 1990421, 1642, '0', -3527.85, 1105.29, 8.20, 3.93, 120, 0), -- Isle of Fangs, Zuldazar
(@GUID+2165, 1990421, 1642, '0', -3016.72, 688.42, 15.60, 3.93, 120, 0), -- Tusk Isle, Zuldazar
(@GUID+2381, 1990421, 1642, '0', -1847.67, 1197.70, 53.70, 3.93, 120, 0), -- The Mugambala, Zuldazar
(@GUID+2023, 1990402, 1643, '0', -1784.51, -727.38, 62.60, 3.93, 120, 0), -- Freehold, Tiragarde Sound
(@GUID+2042, 1990420, 1643, '0', -728.98, 708.57, 64.30, 3.93, 120, 0), -- Vigil Hill, Tiragarde Sound
(@GUID+2060, 1990420, 1643, '0', 1169.57, 26.07, 14.70, 3.93, 120, 0), -- Hatherford, Tiragarde Sound
(@GUID+2067, 1990421, 1643, '0', -252.58, -360.44, 116.50, 3.93, 120, 0), -- Timberfell Outpost, Tiragarde Sound
(@GUID+2074, 1990420, 1643, '0', -91.74, -631.32, 6.60, 3.93, 120, 0), -- Bridgeport, Tiragarde Sound
(@GUID+2077, 1990402, 1643, '0', -1686.04, -1418.53, 35.60, 3.93, 120, 0), -- Castaway Point, Tiragarde Sound
(@GUID+2079, 1990420, 1643, '0', -919.96, -694.55, 115.30, 3.93, 120, 0), -- Kennings Lodge, Tiragarde Sound
(@GUID+2084, 1990420, 1643, '0', 891.00, 1066.59, 62.70, 3.93, 120, 0), -- Norwington Estate, Tiragarde Sound
(@GUID+2086, 1990420, 1643, '0', 2497.52, -42.37, 55.50, 3.93, 120, 0), -- Brennadam, Stormsong Valley
(@GUID+2087, 1990420, 1643, '0', 1082.95, 2349.85, 4.00, 3.93, 120, 0), -- Outrigger Post, Tiragarde Sound
(@GUID+2088, 1990420, 1643, '0', 2701.28, -545.57, 5.70, 4.25, 120, 0), -- Mildenhall Meadery, Stormsong Valley
(@GUID+2089, 1990402, 1643, '0', 3754.62, 1070.60, 7.20, 3.93, 120, 0), -- Seekers Vista, Stormsong Valley
(@GUID+2090, 1990421, 1643, '0', 2128.50, 351.99, 128.00, 3.93, 120, 0), -- Hillcrest Pasture, Stormsong Valley
(@GUID+2091, 1990421, 1643, '0', 2638.49, 1140.15, 98.60, 3.93, 120, 0), -- Stonetusk Watch, Stormsong Valley
(@GUID+2092, 1990421, 1643, '0', 3300.98, 264.88, 83.20, 3.93, 120, 0), -- Diretusk Hollow, Stormsong Valley
(@GUID+2093, 1990421, 1643, '0', 2739.39, -964.68, 84.80, 3.93, 120, 0), -- Ironmaul Overlook, Stormsong Valley
(@GUID+2094, 1990421, 1643, '0', 3891.08, 425.15, 130.80, 3.93, 120, 0), -- Warfang Hold, Stormsong Valley
(@GUID+2095, 1990421, 1643, '0', 4254.02, -1078.82, 179.10, 3.93, 120, 0), -- Shrine of the Storm, Stormsong Valley
(@GUID+2096, 1990420, 1643, '0', -78.05, -2646.35, 2.00, 3.93, 120, 0), -- Tol Dagor, Tiragarde Sound
(@GUID+2097, 1990420, 1643, '0', 2993.09, 916.75, 15.00, 3.93, 120, 0), -- Deadwash, Stormsong Valley
(@GUID+2101, 1990420, 1643, '0', 2510.09, 460.84, 67.00, 3.93, 120, 0), -- The Amber Waves, Stormsong Valley
(@GUID+2102, 1990420, 1643, '0', 1176.62, 1840.38, 124.80, 3.93, 120, 0), -- Roughneck Camp, Tiragarde Sound
(@GUID+2106, 1990420, 1643, '0', -740.61, 3117.29, 329.00, 3.93, 120, 0), -- Arom's Stand, Drustvar
(@GUID+2107, 1990420, 1643, '0', 102.13, 3480.34, 197.30, 3.93, 120, 0), -- Watchman's Rise, Drustvar
(@GUID+2108, 1990420, 1643, '0', -1499.97, 3757.73, 6.70, 3.93, 120, 0), -- Falconhurst, Drustvar
(@GUID+2109, 1990402, 1643, '0', 633.98, 3831.44, 102.00, 3.93, 120, 0), -- Whitegrove Chapel, Drustvar
(@GUID+2127, 1990402, 1643, '0', -391.10, 4205.89, 29.80, 4.25, 120, 0), -- Anyport, Drustvar
(@GUID+2133, 1990420, 1643, '0', 4073.13, -1084.64, 184.20, 4.71, 120, 0), -- Shrine of the Storm, Stormsong Valley
(@GUID+2135, 1990421, 1643, '0', 342.83, 3162.44, 367.20, 3.93, 120, 0), -- Krazzlefrazz Outpost, Drustvar
(@GUID+2137, 1990420, 1643, '0', 2646.84, 1596.28, 58.40, 3.93, 120, 0), -- Millstone Hamlet, Stormsong Valley
(@GUID+2138, 1990420, 1643, '0', 3374.16, 1399.36, 42.40, 3.93, 120, 0), -- Fort Daelin, Stormsong Valley
(@GUID+2139, 1990421, 1643, '0', 4134.57, -108.04, 209.20, 4.25, 120, 0), -- Windfall Cavern, Stormsong Valley
(@GUID+2140, 1990421, 1643, '0', -189.64, -1485.97, 14.80, 3.93, 120, 0), -- Plunder Harbor, Tiragarde Sound
(@GUID+2273, 1990421, 1643, '0', 1399.26, 2045.43, 265.00, 3.93, 120, 0), -- Waning Glacier, Tiragarde Sound
(@GUID+2274, 1990421, 1643, '0', -999.07, 1495.88, 48.40, 3.93, 120, 0), -- Swiftwind Post, Drustvar
(@GUID+2275, 1990421, 1643, '0', 620.91, 1742.37, 1.40, 3.93, 120, 0), -- Mudfisher Cove, Drustvar
(@GUID+2276, 1990421, 1643, '0', 141.66, -2539.45, 1.00, 3.93, 120, 0), -- Tol Dagor, Tiragarde Sound
(@GUID+2277, 1990420, 1643, '0', 553.17, -125.12, 25.90, 3.93, 120, 0), -- Proudmoore Keep, Tiragarde Sound
(@GUID+2278, 1990420, 1643, '0', 467.69, -640.65, 28.60, 3.93, 120, 0), -- Mariner's Row, Tiragarde Sound
(@GUID+2279, 1990421, 1643, '0', -807.11, 1043.01, 51.20, 3.93, 120, 0), -- Stonefist Watch, Tiragarde Sound
(@GUID+2441, 1990421, 1643, '0', 3284.02, 4902.46, 4.20, 3.93, 120, 0), -- Prospectus Bay, Mechagon
(@GUID+2442, 1990420, 1643, '0', 3046.41, 4802.76, 1.70, 3.93, 120, 0), -- Overspark Expedition Camp, Mechagon
(@GUID+2403, 1990402, 1718, '0', 2079.95, -1565.26, -408.30, 3.61, 120, 0), -- Kelya's Grave, Nazjatar
(@GUID+2404, 1990421, 1718, '0', 990.81, -424.00, -278.60, 3.93, 120, 0), -- Newhome, Nazjatar
(@GUID+2405, 1990421, 1718, '0', 1709.18, -1792.62, -418.80, 3.93, 120, 0), -- Zin'Azshari, Nazjatar
(@GUID+2406, 1990420, 1718, '0', 1654.43, -1558.80, -416.40, 3.93, 120, 0), -- Orise's Vigil, Nazjatar
(@GUID+2407, 1990420, 1718, '0', 1749.16, -1033.34, -374.20, 3.93, 120, 0), -- Utama's Stand, Nazjatar
(@GUID+2408, 1990420, 1718, '0', 1253.15, -99.86, -328.10, 3.93, 120, 0), -- Mezzamere, Nazjatar
(@GUID+2409, 1990420, 1718, '0', 361.45, -297.95, -192.60, 3.93, 120, 0), -- Wreck of the Old Blanchy, Nazjatar
(@GUID+2410, 1990420, 1718, '0', 1710.20, 239.07, -363.00, 3.93, 120, 0), -- Ashen Strand, Nazjatar
(@GUID+2411, 1990421, 1718, '0', 1723.81, 130.68, -369.70, 3.93, 120, 0), -- Ashen Strand, Nazjatar
(@GUID+2412, 1990421, 1718, '0', 451.54, 56.12, -145.00, 3.93, 120, 0), -- Wreck of the Hungry Riverbeast, Nazjatar
(@GUID+2437, 1990421, 1718, '0', 1318.75, -1128.32, -349.20, 3.93, 120, 0), -- Ekka's Hideaway, Nazjatar
(@GUID+2482, 1990421, 1718, '0', 2115.03, -582.93, -609.10, 3.93, 120, 0), -- The Tidal Conflux, Nazjatar
(@GUID+2483, 1990420, 1718, '0', 2114.79, -523.21, -609.20, 3.93, 120, 0), -- The Tidal Conflux, Nazjatar
(@GUID+2544, 1990405, 1795, '0', 687.71, 1494.81, 412.50, 3.93, 120, 0), -- Mistfall Village, Vale of Eternal Blossoms
(@GUID+2395, 1990401, 2222, '0', -1900.44, 1216.76, 5451.10, 3.93, 120, 0), -- Oribos
(@GUID+2398, 1990401, 2222, '0', 1978.74, -2689.75, 3338.00, 3.61, 120, 0), -- Bleak Redoubt, Maldraxxus
(@GUID+2488, 1990401, 2222, '0', -2621.98, 6012.49, 4116.00, 3.93, 120, 0), -- Darkhaven, Revendreth
(@GUID+2511, 1990401, 2222, '0', -2170.12, 7698.52, 4096.50, 3.93, 120, 0), -- Sanctuary of the Mad, Revendreth
(@GUID+2512, 1990401, 2222, '0', -1846.27, 5395.16, 4063.40, 3.93, 120, 0), -- Halls of Atonement, Revendreth
(@GUID+2513, 1990401, 2222, '0', -1796.88, 5977.69, 4126.30, 3.93, 120, 0), -- Old Gate, Revendreth
(@GUID+2514, 1990401, 2222, '0', -3385.70, 5463.46, 4275.50, 3.93, 120, 0), -- Pridefall Hamlet, Revendreth
(@GUID+2515, 1990401, 2222, '0', -1422.75, 7954.01, 4034.10, 3.93, 120, 0), -- Dominance Keep, Revendreth
(@GUID+2517, 1990401, 2222, '0', -1302.69, 6369.65, 4185.10, 3.93, 120, 0), -- Menagerie of the Master, Revendreth
(@GUID+2518, 1990401, 2222, '0', -2950.60, 6723.13, 4038.90, 3.93, 120, 0), -- Wanecrypt Hill, Revendreth
(@GUID+2519, 1990401, 2222, '0', -4158.75, -4627.77, 6534.50, 3.93, 120, 0), -- Aspirant's Rest, Bastion
(@GUID+2520, 1990401, 2222, '0', -2303.08, -4359.41, 6600.60, 3.93, 120, 0), -- Sagehaven, Bastion
(@GUID+2528, 1990401, 2222, '0', -1634.67, -5813.99, 6852.10, 3.93, 120, 0), -- Elysian Hold, Bastion
(@GUID+2529, 1990401, 2222, '0', -2942.08, -4851.71, 6704.30, 3.93, 120, 0), -- Hero's Rest, Bastion
(@GUID+2537, 1990401, 2222, '0', -2189.10, 7225.68, 4240.40, 3.93, 120, 0), -- Charred Ramparts, Revendreth
(@GUID+2548, 1990401, 2222, '0', -1850.38, 7587.42, 4193.10, 3.93, 120, 0), -- Sinfall, Revendreth
(@GUID+2558, 1990401, 2222, '0', 2491.25, -1837.10, 3272.20, 3.93, 120, 0), -- The Spearhead, Maldraxxus
(@GUID+2559, 1990401, 2222, '0', 3589.01, -1744.56, 3226.20, 3.93, 120, 0), -- Spider's Watch, Maldraxxus
(@GUID+2560, 1990401, 2222, '0', 3533.68, -2764.64, 3344.00, 3.93, 120, 0), -- Keres' Rest, Maldraxxus
(@GUID+2561, 1990401, 2222, '0', 2893.32, -3646.03, 3321.70, 3.93, 120, 0), -- Renounced Bastille, Maldraxxus
(@GUID+2564, 1990401, 2222, '0', 2582.47, -2518.76, 3307.80, 3.93, 120, 0), -- Theater of Pain, Maldraxxus
(@GUID+2569, 1990401, 2222, '0', 1780.32, -3037.29, 3278.10, 3.93, 120, 0), -- Plague Watch, Maldraxxus
(@GUID+2584, 1990401, 2222, '0', -5991.72, 652.75, 5504.60, 3.93, 120, 0), -- Glitterfall Basin, Ardenweald
(@GUID+2585, 1990401, 2222, '0', -6141.78, -205.13, 5582.30, 3.93, 120, 0), -- Tirna Vaal, Ardenweald
(@GUID+2586, 1990401, 2222, '0', -6901.63, 17.22, 5460.60, 3.93, 120, 0), -- Hibernal Hollow, Ardenweald
(@GUID+2587, 1990401, 2222, '0', -6786.56, 1008.80, 5712.10, 3.93, 120, 0), -- Heart of the Forest, Ardenweald
(@GUID+2588, 1990401, 2222, '0', -6819.23, 1806.90, 5561.30, 3.93, 120, 0), -- Root-Home, Ardenweald
(@GUID+2589, 1990401, 2222, '0', -7745.40, 659.88, 5521.50, 3.93, 120, 0), -- Claw's Edge, Ardenweald
(@GUID+2590, 1990401, 2222, '0', -6826.48, 800.73, 5664.30, 3.93, 120, 0), -- Refugee Camp, Ardenweald
(@GUID+2680, 1990401, 2222, '0', -1801.76, -3802.84, 6579.50, 3.93, 120, 0), -- Terrace of the Collectors, Bastion
(@GUID+2724, 1990401, 2374, '0', -4210.99, 686.65, -41.20, 3.93, 120, 0), -- Haven, Zereth Mortis
(@GUID+2725, 1990401, 2374, '0', -3538.51, 681.71, -44.70, 3.93, 120, 0), -- Faith's Repose, Zereth Mortis
(@GUID+2728, 1990401, 2374, '0', -3728.98, -593.01, -7.50, 3.93, 120, 0), -- Pilgrim's Grace, Zereth Mortis
(@GUID+2773, 1990400, 2444, '0', -5339.57, 1456.62, 777.60, 3.93, 120, 0), -- Azure Archives, Azure Span
(@GUID+2774, 1990400, 2444, '0', -3798.96, 406.45, 659.50, 3.93, 120, 0), -- Camp Antonidas, Azure Span
(@GUID+2784, 1990400, 2444, '0', -5183.14, -1412.03, 529.90, 3.93, 120, 0), -- Camp Nowhere, Azure Span
(@GUID+2786, 1990400, 2444, '0', -2769.06, -1689.83, 968.20, 3.93, 120, 0), -- Rhonin's Shield, Azure Span
(@GUID+2787, 1990400, 2444, '0', -2573.58, 147.82, 859.90, 3.93, 120, 0), -- Cobalt Assembly, Azure Span
(@GUID+2788, 1990400, 2444, '0', -2112.69, -1618.64, 973.60, 3.93, 120, 0), -- Theron's Watch, Azure Span
(@GUID+2789, 1990400, 2444, '0', -2644.13, 3412.31, 448.70, 3.93, 120, 0), -- Three-Falls Lookout, Azure Span
(@GUID+2790, 1990400, 2444, '0', 206.84, 367.98, 344.60, 3.93, 120, 0), -- Timberstep Outpost, Ohn'ahran Plains
(@GUID+2792, 1990400, 2444, '0', -704.48, 2050.90, 480.60, 3.93, 120, 0), -- Maruukai, Ohn'ahran Plains
(@GUID+2793, 1990400, 2444, '0', -2576.26, 1394.61, 557.00, 3.93, 120, 0), -- Forkriver Crossing, Ohn'ahran Plains
(@GUID+2794, 1990400, 2444, '0', -1669.17, 3790.55, 487.40, 3.93, 120, 0), -- Teerakai, Ohn'ahran Plains
(@GUID+2795, 1990400, 2444, '0', -664.66, 3298.99, 404.90, 3.93, 120, 0), -- Broadhoof Outpost, Ohn'ahran Plains
(@GUID+2796, 1990400, 2444, '0', -1491.50, 4566.61, 160.10, 3.93, 120, 0), -- Shady Sanctuary, Ohn'ahran Plains
(@GUID+2797, 1990400, 2444, '0', 149.86, 1761.92, 372.00, 3.93, 120, 0), -- Emberwatch, Ohn'ahran Plains
(@GUID+2798, 1990400, 2444, '0', -1502.53, 729.18, 531.80, 3.93, 120, 0), -- Pinewood Post, Ohn'ahran Plains
(@GUID+2799, 1990400, 2444, '0', -442.34, 409.78, 518.40, 3.93, 120, 0), -- Rusza'thar Reach, Ohn'ahran Plains
(@GUID+2800, 1990400, 2444, '0', 654.90, 3259.60, 2.10, 3.61, 120, 0), -- Uktulut Outpost, The Waking Shores
(@GUID+2801, 1990400, 2444, '0', 951.52, 2760.06, 203.80, 3.93, 120, 0), -- Apex Observatory, The Waking Shores
(@GUID+2802, 1990400, 2444, '0', 2339.28, 2637.61, 383.90, 3.93, 120, 0), -- Obsidian Throne, The Waking Shores
(@GUID+2803, 1990400, 2444, '0', 3910.18, 999.29, 14.60, 3.93, 120, 0), -- Uktulut Pier, The Waking Shores
(@GUID+2804, 1990400, 2444, '0', 3409.95, 324.64, 20.30, 3.93, 120, 0), -- Uktulut Backwater, The Waking Shores
(@GUID+2805, 1990400, 2444, '0', 3510.34, -1409.17, 93.40, 3.93, 120, 0), -- Wingrest Embassy, The Waking Shores
(@GUID+2806, 1990400, 2444, '0', 2323.31, -531.65, 54.80, 3.93, 120, 0), -- Life Vault Ruins, The Waking Shores
(@GUID+2807, 1990400, 2444, '0', 1755.25, 44.12, 312.80, 3.93, 120, 0), -- Ruby Life Pools, The Waking Shores
(@GUID+2808, 1990400, 2444, '0', 1849.22, 1284.49, 188.50, 3.61, 120, 0), -- Obsidian Bulwark, The Waking Shores
(@GUID+2809, 1990400, 2444, '0', 941.79, 834.41, 130.30, 3.93, 120, 0), -- Dragonscale Basecamp, The Waking Shores
(@GUID+2810, 1990400, 2444, '0', -8.03, -842.19, 838.50, 3.93, 120, 0), -- Valdrakken, Thaldraszus
(@GUID+2811, 1990400, 2444, '0', -316.00, -2053.99, 942.90, 3.93, 120, 0), -- Gelikyr Post, Thaldraszus
(@GUID+2812, 1990400, 2444, '0', -1285.83, -2945.32, 1174.80, 3.61, 120, 0), -- Temporal Conflux, Thaldraszus
(@GUID+2813, 1990400, 2444, '0', 1380.72, -1891.49, 536.80, 3.93, 120, 0), -- Algeth'era, Thaldraszus
(@GUID+2815, 1990400, 2444, '0', -1116.86, -483.13, 1011.30, 3.93, 120, 0), -- Garden Shrine, Thaldraszus
(@GUID+2816, 1990400, 2444, '0', -1123.42, -2706.84, 1039.90, 3.93, 120, 0), -- Shifting Sands, Thaldraszus
(@GUID+2817, 1990400, 2444, '0', 2612.12, -1151.98, 322.50, 3.93, 120, 0), -- Skytop Observatory, The Waking Shores
(@GUID+2818, 1990400, 2444, '0', 396.65, -4184.89, 1555.40, 3.93, 120, 0), -- Vault of the Incarnates, Thaldraszus
(@GUID+2825, 1990400, 2444, '0', -2442.62, 2526.70, 624.20, 3.93, 120, 0), -- Ohn'iri Springs, Ohn'ahran Plains
(@GUID+2855, 1990400, 2444, '0', 6409.71, -2558.27, 13.70, 3.93, 120, 0), -- Morqut Village, The Forbidden Reach
(@GUID+2915, 1990400, 2444, '0', -1713.97, 7075.85, 198.30, 3.93, 120, 0), -- Bel'ameth, Amirdrassil
(@GUID+2863, 1990400, 2454, '0', -322.57, 2034.03, -64.60, 3.93, 120, 0), -- Loamm, Zaralek Cavern
(@GUID+2864, 1990400, 2454, '0', 1063.22, 2357.44, -176.60, 3.93, 120, 0), -- Obsidian Rest, Zaralek Cavern
(@GUID+2865, 1990400, 2454, '0', -957.30, 3142.23, 50.70, 3.93, 120, 0), -- Dragonscale Camp, Zaralek Cavern
(@GUID+2902, 1990400, 2548, '0', -1714.35, 7076.14, 198.30, 3.93, 120, 0), -- Central Encampment, The Emerald Dream
(@GUID+2903, 1990400, 2548, '0', -1326.38, 5748.05, 45.40, 3.93, 120, 0), -- Verdant Landing, The Emerald Dream
(@GUID+2904, 1990400, 2548, '0', -79.62, 6756.07, 133.20, 3.93, 120, 0), -- Eye of Ysera, The Emerald Dream
(@GUID+2905, 1990400, 2548, '0', -280.98, 8218.58, 101.30, 3.93, 120, 0), -- Wellspring Overlook, The Emerald Dream
(@GUID+3192, 1990408, 2694, '0', -126.23, -1671.27, 1072.70, 3.93, 120, 0), -- Har'athir, Harandar
(@GUID+3193, 1990408, 2694, '0', -158.15, -515.58, 906.10, 3.93, 120, 0), -- The Den, Harandar
(@GUID+3194, 1990408, 2694, '0', 1360.34, -1311.67, 1049.30, 4.25, 120, 0), -- Har'kuai, Harandar
(@GUID+3195, 1990408, 2694, '0', -874.85, 1178.63, 1287.20, 3.93, 120, 0), -- Har'alnor, Harandar
(@GUID+3196, 1990408, 2694, '0', 1327.48, 890.09, 1346.30, 3.93, 120, 0), -- Har'mara, Harandar
(@GUID+2988, 1990406, 2706, '0', 67.57, 537.78, 4.20, 3.93, 120, 0), -- The Incontinental Hotel
(@GUID+2996, 1990406, 2706, '0', -383.98, 521.49, 1.00, 3.93, 120, 0), -- The Heaps
(@GUID+2997, 1990406, 2706, '0', -16.04, 916.71, 0.80, 3.93, 120, 0), -- Slam Central Station
(@GUID+2998, 1990406, 2706, '0', 578.27, 226.83, -6.60, 3.61, 120, 0), -- Demolition Dome
(@GUID+2999, 1990406, 2706, '0', 40.33, 155.48, -15.00, 3.93, 120, 0), -- The Gallagio
(@GUID+3029, 1990407, 2738, '0', -634.35, 8.27, 531.90, 3.93, 120, 0), -- Tazavesh, K'aresh
(@GUID+3030, 1990407, 2738, '0', -138.33, -568.48, -32.50, 3.93, 120, 0), -- Eco-Dome: Rhovan, K'aresh
(@GUID+3031, 1990407, 2738, '0', 1292.25, -1097.30, -97.70, 3.93, 120, 0), -- The Oasis, K'aresh
(@GUID+3032, 1990407, 2738, '0', 1612.07, 229.20, -153.90, 3.93, 120, 0), -- Shan'dorah, K'aresh
(@GUID+3033, 1990407, 2738, '0', 1966.24, 1740.01, -276.80, 3.93, 120, 0), -- Shadow Point, K'aresh
(@GUID+3034, 1990407, 2738, '0', 1162.68, 1278.15, -89.20, 3.93, 120, 0), -- Overlook Zo'Shuul, K'aresh
(@GUID+3035, 1990407, 2738, '0', -242.50, 755.82, 245.90, 3.93, 120, 0), -- Hosaas Rest, K'aresh
(@GUID+3119, 1990408, 2771, '0', 1663.92, 1052.30, 42.40, 3.93, 120, 0), -- The Ingress, Voidstorm
(@GUID+3120, 1990408, 2771, '0', 659.25, 506.38, -232.00, 3.93, 120, 0), -- Locus Point, Voidstorm
(@GUID+3121, 1990408, 2771, '0', 962.29, -398.29, -132.70, 3.93, 120, 0), -- Howling Ridge, Voidstorm
(@GUID+3123, 1990408, 2771, '0', 2977.94, 252.43, -107.30, 3.93, 120, 0); -- Masters' Perch, Voidstorm
