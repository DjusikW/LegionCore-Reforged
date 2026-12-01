-- Gilneas terrain swaps, aligned with cata-preservation-434 (terrain_swap_defaults + conditions 25):
--   638 "Gilneas" (start-area city, Merchant Square gates closed) only until 14222 "Last Stand" is rewarded,
--   655 "Gilneas_terrain1" (broken Duskmist Shore) once 14386 is rewarded, 656 not used there.
-- 2026_11_16_10 kept 638 for everyone in Gilneas City and 4714/2 gave 656: during 24904 "The Battle for Gilneas City"
-- the closed gates stood in front of the army at Merchant Square / Livery Outpost (softlock).
DELETE FROM `phase_definitions` WHERE `zoneId`=4755 AND `entry`=2;
INSERT INTO `phase_definitions` (`zoneId`,`entry`,`phasemask`,`phaseId`,`PreloadMapID`,`VisibleMapID`,`UiWorldMapAreaID`,`flags`,`comment`) VALUES
(4755,2,0,'',655,678,0,0,'Gilneas City terrain after 14386 (as zone 4714 entry 1)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=23 AND `SourceGroup`=4755 AND `SourceEntry`=2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(23,4755,2,0,0,8,0,14386,0,0,0,0,'','Gilneas City terrain 655 - 14386 rewarded');
-- 656 has no counterpart in 4.3.4 data
DELETE FROM `phase_definitions` WHERE `zoneId`=4714 AND `entry`=2 AND `PreloadMapID`=656;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=23 AND `SourceGroup`=4714 AND `SourceEntry`=2;
