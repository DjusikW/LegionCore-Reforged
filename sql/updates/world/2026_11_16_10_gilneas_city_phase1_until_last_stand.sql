-- Gilneas City (zone 4755): phase_definitions entry 1 added phase 1 to every player in the city, forever. After the start
-- area (14222 "Last Stand") players came back for 24904 "The Battle for Gilneas City" and saw the start-area NPCs
-- (Sister Almyra, Panicked Citizens) and the closed Merchant Square gate 47153 (phaseMask 191) in front of the army.
-- Phase 1 now only until 14222 is rewarded; the terrain swap 638 stays for everyone.
DELETE FROM `phase_definitions` WHERE `zoneId`=4755 AND `entry` IN (1,2);
INSERT INTO `phase_definitions` (`zoneId`,`entry`,`phasemask`,`phaseId`,`PreloadMapID`,`VisibleMapID`,`UiWorldMapAreaID`,`flags`,`comment`) VALUES
(4755,1,1,'',638,0,0,0,'Worgen Start location (before 14222)'),
(4755,2,0,'',638,0,0,0,'Worgen Start location terrain (after 14222)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=23 AND `SourceGroup`=4755 AND `SourceEntry` IN (1,2);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(23,4755,1,0,0,8,0,14222,0,0,1,0,'','Gilneas City phase 1 - 14222 Last Stand not rewarded'),
(23,4755,2,0,0,8,0,14222,0,0,0,0,'','Gilneas City terrain only - 14222 Last Stand rewarded');
