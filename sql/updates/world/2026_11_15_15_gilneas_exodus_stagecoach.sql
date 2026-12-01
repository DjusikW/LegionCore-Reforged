-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 24438 "Exodus" (Greymane Manor -> Stormglen Village, Gilneas): ride the stagecoach to Prince Liam.
-- Broken: the static Stagecoach Harness 38755 and Carriage 44928 at the manor stood in phase 8374 (Duskhaven
-- before the earthquake), so they were invisible during the quest (phase 16384); the carriage only teleported the
-- player (SmartAI on spellclick); harness 43336 and carriage 44928 had VehicleId 0 and 43336 had no waypoints.
-- Now (after LoA-Pandaria-Playerbots: C++ npc_stagecoach_harness / npc_stagecoach_carriage_exodus, data from the
-- Pandaria 5.4.8 world DB and world.gilneas.sql): talking to the carriage with the quest complete summons a harness
-- that carries a carriage with the player in seat 1 along 33 waypoints; the player is set down by Liam at point 30.
-- Revert:
--   UPDATE creature SET phaseMask=8374 WHERE guid IN (148584,148523);
--   UPDATE creature_template SET VehicleId=0, ScriptName='' WHERE entry=43336;
--   UPDATE creature_template SET VehicleId=0, npcflag=16777216, AIName='SmartAI', ScriptName='' WHERE entry=44928;
--   UPDATE vehicle_template_accessory SET accessory_entry=43337, description='43336 - 43337' WHERE EntryOrAura=43336 AND seat_id=2;
--   UPDATE vehicle_template_accessory SET seat_id=1 WHERE EntryOrAura=44928 AND accessory_entry=38853;
--   DELETE FROM script_waypoint WHERE entry=43336; DELETE FROM creature_text WHERE CreatureID=51409 AND GroupID=0;
--   INSERT INTO npc_spellclick_spells VALUES (44928,46598,1,0,1),(44928,72767,1,0,1);
--   INSERT INTO smart_scripts (entryorguid,source_type,id,link,event_type,event_chance,action_type,action_param1,target_type,target_x,target_y,target_z,target_o,comment)
--     VALUES (44928,0,0,0,73,100,62,654,7,-2210.22,1810.17,11.95,3.2,'on click - tele player');
UPDATE creature SET phaseMask=180224 WHERE guid IN (148584,148523) AND id IN (38755,44928);

UPDATE creature_template SET VehicleId=958, AIName='', ScriptName='npc_stagecoach_harness' WHERE entry=43336;
UPDATE creature_template SET VehicleId=959, npcflag=1, AIName='', ScriptName='npc_stagecoach_carriage_exodus' WHERE entry=44928;
DELETE FROM smart_scripts WHERE entryorguid=44928 AND source_type=0;
-- add_npc_flag would put the spellclick flag back and the click would board the static carriage instead of the gossip.
DELETE FROM npc_spellclick_spells WHERE npc_entry=44928;

-- The summoned harness carries the carriage 44928 (seat 2); seat 1 of the carriage is the player's.
DELETE FROM vehicle_template_accessory WHERE EntryOrAura=43336 AND seat_id=2;
INSERT INTO vehicle_template_accessory (EntryOrAura,accessory_entry,seat_id,offsetX,offsetY,offsetZ,offsetO,minion,description,summontype,summontimer) VALUES
(43336,44928,2,0,0,-0.0139,0,1,'Stagecoach Harness - Stagecoach Carriage',8,0);
UPDATE vehicle_template_accessory SET seat_id=0 WHERE EntryOrAura=44928 AND accessory_entry=38853 AND seat_id=1;

DELETE FROM creature_text WHERE CreatureID=51409 AND GroupID=0;
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(51409,0,0,'Look out! We''re under attack!',14,0,100,0,0,0,8328,'Lorna Crowley - stagecoach ambush');

DELETE FROM script_waypoint WHERE entry=43336;
INSERT INTO script_waypoint (entry,pointid,location_x,location_y,location_z,point_comment) VALUES
(43336, 1, -1681.45, 2508.27, 97.84, 'Stagecoach Harness'),
(43336, 2, -1695.46, 2486.82, 92.64, 'Stagecoach Harness'),
(43336, 3, -1704.99, 2468.26, 84.84, 'Stagecoach Harness'),
(43336, 4, -1698.38, 2447.65, 80.77, 'Stagecoach Harness'),
(43336, 5, -1698.42, 2432.73, 76.52, 'Stagecoach Harness'),
(43336, 6, -1725.88, 2390.50, 60.80, 'Stagecoach Harness'),
(43336, 7, -1735.64, 2362.27, 63.15, 'Stagecoach Harness'),
(43336, 8, -1745.18, 2343.69, 67.34, 'Stagecoach Harness'),
(43336, 9, -1746.53, 2329.92, 69.60, 'Stagecoach Harness'),
(43336, 10, -1757.21, 2300.38, 75.77, 'Stagecoach Harness'),
(43336, 11, -1776.38, 2271.80, 82.11, 'Stagecoach Harness'),
(43336, 12, -1799.38, 2251.48, 87.64, 'Stagecoach Harness'),
(43336, 13, -1826.19, 2238.05, 89.31, 'Stagecoach Harness'),
(43336, 14, -1868.50, 2174.60, 89.31, 'Stagecoach Harness'),
(43336, 15, -1872.45, 2135.71, 89.31, 'Stagecoach Harness'),
(43336, 16, -1872.96, 2075.18, 89.31, 'Stagecoach Harness'),
(43336, 17, -1881.14, 2046.58, 89.31, 'Stagecoach Harness'),
(43336, 18, -1885.72, 2019.56, 89.31, 'Stagecoach Harness'),
(43336, 19, -1876.85, 1970.16, 89.17, 'Stagecoach Harness'),
(43336, 20, -1878.35, 1921.33, 89.13, 'Stagecoach Harness'),
(43336, 21, -1890.52, 1904.26, 89.15, 'Stagecoach Harness'),
(43336, 22, -1990.23, 1901.42, 89.28, 'Stagecoach Harness'),
(43336, 23, -2036.81, 1914.56, 83.23, 'Stagecoach Harness'),
(43336, 24, -2061.07, 1905.41, 73.95, 'Stagecoach Harness'),
(43336, 25, -2093.23, 1881.99, 53.77, 'Stagecoach Harness'),
(43336, 26, -2103.06, 1870.42, 46.52, 'Stagecoach Harness'),
(43336, 27, -2122.61, 1831.95, 29.18, 'Stagecoach Harness'),
(43336, 28, -2146.32, 1814.97, 19.03, 'Stagecoach Harness'),
(43336, 29, -2186.33, 1808.11, 12.11, 'Stagecoach Harness'),
(43336, 30, -2217.77, 1809.60, 11.78, 'Stagecoach Harness'),
(43336, 31, -2239.38, 1805.10, 11.94, 'Stagecoach Harness'),
(43336, 32, -2310.30, 1774.33, 11.05, 'Stagecoach Harness'),
(43336, 33, -2376.50, 1704.52, 11.15, 'Stagecoach Harness');
