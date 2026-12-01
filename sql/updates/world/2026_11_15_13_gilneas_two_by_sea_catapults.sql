-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 14382 "Two By Sea" (Duskhaven, Gilneas): kill the Forsaken Machinist piloting a Forsaken Catapult, take
-- the catapult and launch yourself onto a ship to kill Captain Anson and Captain Morris.
-- Broken: catapult 36283 had the hostile faction 1735, so the client attacked it instead of using its spellclick;
-- the machinist sat in seat 2, and 6 more machinists stood beside the catapults as separate spawns; Launch 68659
-- had no script, so the ships could not be reached.
-- Now (after LoA-Pandaria-Playerbots 2026_10_04_30, MoP 5.4.8 data): faction 35, the machinist in seat 0
-- (killing him frees the driver seat), the standalone machinists removed, 68659 bound to spell_gen_launch
-- (same effects as 66218: DUMMY at DEST_TRAJ + FORCE_CAST on the passenger).
-- Revert:
--   UPDATE creature_template SET faction=1735 WHERE entry=36283;
--   UPDATE vehicle_template_accessory SET seat_id=2, offsetX=-1.58749, offsetY=-1.51857, offsetZ=2.1183, summontype=8, summontimer=0 WHERE EntryOrAura=36283 AND accessory_entry=36292;
--   DELETE FROM spell_script_names WHERE spell_id=68659;
--   and re-insert the creature rows listed at the end of this file.
UPDATE creature_template SET faction=35, unit_flags=16384 WHERE entry=36283;

DELETE FROM vehicle_template_accessory WHERE EntryOrAura=36283;
INSERT INTO vehicle_template_accessory (EntryOrAura,accessory_entry,seat_id,offsetX,offsetY,offsetZ,offsetO,minion,description,summontype,summontimer) VALUES
(36283,36292,0,0,0,0,0,1,'Forsaken Catapult - Forsaken Machinist',6,30000);

DELETE FROM spell_script_names WHERE spell_id=68659;
INSERT INTO spell_script_names (spell_id,ScriptName) VALUES (68659,'spell_gen_launch');

DELETE FROM creature_addon WHERE guid IN (149158,149175,149177,149180,149181,149200);
DELETE FROM creature WHERE id=36292 AND guid IN (149158,149175,149177,149180,149181,149200);

-- Removed spawns (for the revert):
-- INSERT INTO `creature` VALUES (149158,36292,654,4714,5720,1,8192,'',30054,0,-2046.56,2544.94,-1.92011,0.20944,60,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
-- INSERT INTO `creature` VALUES (149175,36292,654,4714,5720,1,8192,'',30057,0,-2036.7,2592.44,2.96491,5.96903,60,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
-- INSERT INTO `creature` VALUES (149177,36292,654,4714,5720,1,8192,'',30056,0,-1982.44,2661.19,0.62804,4.93928,60,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
-- INSERT INTO `creature` VALUES (149180,36292,654,4714,5720,1,8192,'',30054,0,-2090.19,2507.16,1.69648,6.02139,60,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
-- INSERT INTO `creature` VALUES (149181,36292,654,4714,5720,1,8192,'',30056,0,-2077.52,2597.63,7.49282,6.05629,60,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
-- INSERT INTO `creature` VALUES (149200,36292,654,4714,5720,1,8192,'',30056,0,-2046.56,2544.94,0.195683,0.20944,60,0,0,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0);
