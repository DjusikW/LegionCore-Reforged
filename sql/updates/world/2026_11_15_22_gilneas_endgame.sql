-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 26706 "Endgame" (Keel Harbor): wait for Tobias' signal, ride a hippogryph to the Horde gunship, board it with
-- Lorna Crowley, kill Korm Bonegrind (or hold out until the explosives go off) and escape on a wyvern.
-- Broken: nothing gave the credit 43729 "Finale Credit"; the hippogryph 43747 had no gossip, the flight hippogryph
-- 43751 and the wyvern 43713 had no VehicleId and no AI; the gunship deck crew stood in mid-air (no ship), Lorna
-- Crowley 43566 had no spawn, Korm Bonegrind stood far away at -962 2307.
-- Now: C++ npc_tobias_mistmantle_endgame / npc_hippogryph_endgame / npc_hippogryph / npc_lorna_crowley_endgame /
-- npc_wyvern_endgame / go_gilneas_gunship_rope (ported from LoA-Pandaria-Playerbots SQL 2026_10_04_39 + 2026_10_09_14,
-- after ShatterCore). Spell 81779 (summon wyvern 43713 + KILL_CREDIT 43729) gives the credit; VehicleId 641/983 from
-- MoP 5.4.8 (both exist in Vehicle.db2 7.3.5).
-- Static gunship: GO 800100 type 5, display 8253 (= transport 203428 "Orc Gunship", model is in vmaps, so the decks
-- have collision), at the Pandaria/ShatterCore ship frame, phase 4194304 like the existing deck crew.
-- Spawns: Lorna, 18 grunts, 2 Worgen Warriors, 3 Sharpshooters, the Navigator and 2 roosting wyverns that the
-- Pandaria deck has and we lacked (our 4 grunts, 3 warriors, 1 sharpshooter, Admiral, wyvern and ropes are the same
-- spawns and stay). Korm moved to the furnace room, spawn unit_flags 768 (IMMUNE_TO_PC|NPC) until Lorna's furnace beat.
-- Texts: Tobias groups 0-2 (BT 43813-43840, Pandaria), Lorna groups 10-17 (her group 3 holds the mixed EN/DE sniffed
-- rows, left alone; BT/sound from those rows), Navigator group 0 "Dabu?" (Orcish).
-- Revert:
--   UPDATE creature_template SET npcflag=npcflag&~1, ScriptName='' WHERE entry=43747;
--   UPDATE creature_template SET VehicleId=0, ScriptName='' WHERE entry IN (43751,43713);
--   UPDATE creature_template SET ScriptName='' WHERE entry IN (43749,43566);
--   UPDATE creature_template SET AIName='' WHERE entry=43727;
--   DELETE FROM smart_scripts WHERE entryorguid=43727 AND source_type=0;
--   UPDATE gameobject_template SET ScriptName='' WHERE entry=204428;
--   UPDATE gameobject SET phaseMask=191 WHERE guid IN (47147,47208);
--   DELETE FROM gameobject WHERE guid BETWEEN 15100013 AND 15100016;
--   DELETE FROM gameobject_template WHERE entry=800100;
--   DELETE FROM creature WHERE guid BETWEEN 15100013 AND 15100039;
--   UPDATE creature SET position_x=-962.076, position_y=2307.14, position_z=120.604, orientation=3.09623, unit_flags=0, spawntimesecs=60 WHERE guid=149789;
--   DELETE FROM creature_text WHERE comment='Endgame';

UPDATE creature_template SET npcflag=npcflag|1, AIName='', ScriptName='npc_hippogryph_endgame' WHERE entry=43747;
UPDATE creature_template SET VehicleId=641, AIName='', ScriptName='npc_hippogryph' WHERE entry=43751;
UPDATE creature_template SET VehicleId=983, AIName='', ScriptName='npc_wyvern_endgame' WHERE entry=43713;
UPDATE creature_template SET AIName='', ScriptName='npc_tobias_mistmantle_endgame' WHERE entry=43749;
UPDATE creature_template SET AIName='', ScriptName='npc_lorna_crowley_endgame' WHERE entry=43566;
DELETE FROM smart_scripts WHERE entryorguid IN (43713,43751) AND source_type=0;

-- Lorna Crowley (quest giver) asks Tobias for a waiting line on accept (MoP 5.4.8 SmartAI).
UPDATE creature_template SET AIName='SmartAI' WHERE entry=43727 AND ScriptName='';
DELETE FROM smart_scripts WHERE entryorguid=43727 AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(43727,0,0,0,'',19,0,100,0,26706,0,0,0,0,1,0,0,0,0,0,0,19,43749,60,0,0,0,0,0,0,'Lorna Crowley - On Quest 26706 Accept - Tobias Mistmantle says a waiting line');

-- Static gunship + Incendiary Explosives in the furnace room
DELETE FROM gameobject_template WHERE entry=800100;
INSERT INTO gameobject_template (entry,type,displayId,name,IconName,castBarCaption,unk1,size,AIName,ScriptName,VerifiedBuild) VALUES
(800100,5,8253,'Orc Gunship','','','',1,'','',0);
DELETE FROM gameobject WHERE guid BETWEEN 15100013 AND 15100016;
INSERT INTO gameobject (guid,id,map,zoneId,areaId,spawnMask,phaseMask,PhaseId,position_x,position_y,position_z,orientation,rotation0,rotation1,rotation2,rotation3,spawntimesecs,animprogress,state) VALUES
(15100013,800100,654,4714,4714,1,4194304,'',-1465.76,3251.48,93.84,2.14335,0,0,0.878003,0.478655,7200,255,1),
(15100014,204458,654,4714,4714,1,4194304,'',-1494.8164,3296.5706,104.2867,2.14335,0,0,0.878003,0.478655,7200,255,1),
(15100015,204458,654,4714,4714,1,4194304,'',-1493.0065,3297.7837,104.2948,2.14335,0,0,0.878003,0.478655,7200,255,1),
(15100016,204458,654,4714,4714,1,4194304,'',-1496.3229,3294.9650,104.2769,2.14335,0,0,0.878003,0.478655,7200,255,1);

-- Top-deck ropes: visible in the 26706 phase, click = down to the rafters
UPDATE gameobject SET phaseMask=191|4194304 WHERE guid IN (47147,47208) AND id=204428;
UPDATE gameobject_template SET ScriptName='go_gilneas_gunship_rope' WHERE entry=204428;

-- Korm Bonegrind to the furnace room (ShatterCore 9000554)
UPDATE creature SET position_x=-1436.3203, position_y=3229.6905, position_z=105.4304, orientation=3.18799, MovementType=0, spawndist=0, unit_flags=768, spawntimesecs=120 WHERE guid=149789 AND id=43567;

-- Deck crew missing here (Pandaria world_548 positions)
DELETE FROM creature WHERE guid BETWEEN 15100013 AND 15100039;
INSERT INTO creature (guid,id,map,zoneId,areaId,spawnMask,phaseMask,PhaseId,modelid,equipment_id,position_x,position_y,position_z,orientation,spawntimesecs,spawndist,currentwaypoint,curhealth,curmana,MovementType) VALUES
(15100013,43566,654,4714,4714,1,4194304,'',0,0,-1469.53,3257.18,178.637,2.14335,120,0,0,0,0,0), -- Pandaria 223334
(15100014,42141,654,4714,4714,1,4194304,'',0,0,-1450.46,3274.05,183.789,0.101316,120,0,0,0,0,0), -- Pandaria 223312
(15100015,42141,654,4714,4714,1,4194304,'',0,0,-1493.51,3249.3,183.778,5.79109,120,0,0,0,0,0), -- Pandaria 223313
(15100016,42141,654,4714,4714,1,4194304,'',0,0,-1474.49,3248.86,178.72,5.00569,120,0,0,0,0,0), -- Pandaria 223315
(15100017,42141,654,4714,4714,1,4194304,'',0,0,-1459.93,3260.24,179.101,5.00569,120,0,0,0,0,0), -- Pandaria 223316
(15100018,42141,654,4714,4714,1,4194304,'',0,0,-1487.04,3237.9,183.829,5.00569,120,0,0,0,0,0), -- Pandaria 223318
(15100019,42141,654,4714,4714,1,4194304,'',0,0,-1480.53,3283.47,104.216,5.00569,120,0,0,0,0,0), -- Pandaria 223319
(15100020,42141,654,4714,4714,1,4194304,'',0,0,-1497.27,3256.49,129.571,2.14335,120,0,0,0,0,0), -- Pandaria 223320
(15100021,42141,654,4714,4714,1,4194304,'',0,0,-1472.57,3232.76,103.475,2.14335,120,0,0,0,0,0), -- Pandaria 223321
(15100022,42141,654,4714,4714,1,4194304,'',0,0,-1483.17,3243.47,103.081,2.14335,120,0,0,0,0,0), -- Pandaria 223322
(15100023,42141,654,4714,4714,1,4194304,'',0,0,-1458.74,3273.7,103.502,2.14335,120,0,0,0,0,0), -- Pandaria 223323
(15100024,42141,654,4714,4714,1,4194304,'',0,0,-1490.18,3278.72,104.102,5.63401,120,0,0,0,0,0), -- Pandaria 223324
(15100025,42141,654,4714,4714,1,4194304,'',0,0,-1447.29,3209.93,106.266,2.14335,120,0,0,0,0,0), -- Pandaria 223325
(15100026,42141,654,4714,4714,1,4194304,'',0,0,-1455.52,3237.28,100.673,2.14335,120,0,0,0,0,0), -- Pandaria 223326
(15100027,42141,654,4714,4714,1,4194304,'',0,0,-1443.07,3252.09,103.442,2.14335,120,0,0,0,0,0), -- Pandaria 223327
(15100028,42141,654,4714,4714,1,4194304,'',0,0,-1459.69,3282.16,129.533,2.14335,120,0,0,0,0,0), -- Pandaria 223328
(15100029,42141,654,4714,4714,1,4194304,'',0,0,-1483.85,3237.61,128.319,2.14335,120,0,0,0,0,0), -- Pandaria 223329
(15100030,42141,654,4714,4714,1,4194304,'',0,0,-1472.57,3236.51,127.826,2.14335,120,0,0,0,0,0), -- Pandaria 223330
(15100031,42141,654,4714,4714,1,4194304,'',0,0,-1446.6,3249.2,127.773,2.14335,120,0,0,0,0,0), -- Pandaria 223331
(15100032,43651,654,4714,4714,1,4194304,'',0,0,-1471.44,3252.87,178.637,2.19571,120,0,0,0,0,0), -- Pandaria 223338
(15100033,43651,654,4714,4714,1,4194304,'',0,0,-1436.34,3255.14,183.869,2.19571,120,0,0,0,0,0), -- Pandaria 223339
(15100034,43703,654,4714,4714,1,4194304,'',0,0,-1448.75,3274.17,183.791,3.67924,120,0,0,0,0,0), -- Pandaria 223307
(15100035,43703,654,4714,4714,1,4194304,'',0,0,-1492.13,3247.8,183.788,0.659822,120,0,0,0,0,0), -- Pandaria 223308
(15100036,43703,654,4714,4714,1,4194304,'',0,0,-1469.15,3249.14,178.637,2.14335,120,0,0,0,0,0), -- Pandaria 223335
(15100037,43767,654,4714,4714,1,4194304,'',0,0,-1492.48,3297.94,124.019,4.90097,120,0,0,0,0,0), -- Pandaria 223310
(15100038,43791,654,4714,4714,1,4194304,'',0,0,-1499.84,3248.22,103.942,0.450382,120,0,0,0,0,0), -- Pandaria 220393
(15100039,43791,654,4714,4714,1,4194304,'',0,0,-1442.63,3269.33,103.259,3.67924,120,0,0,0,0,0); -- Pandaria 220394

DELETE FROM creature_text WHERE comment='Endgame';
DELETE FROM creature_text WHERE CreatureID=43749 AND GroupID IN (0,1,2);
DELETE FROM creature_text WHERE CreatureID=43566 AND GroupID BETWEEN 10 AND 17;
DELETE FROM creature_text WHERE CreatureID=43767 AND GroupID=0;
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(43749,0,0,'We must wait for the right time to strike!',12,0,100,0,0,0,43815,'Endgame'),
(43749,0,1,'We must bide our time.  They won''t know what hit them.',12,0,100,0,0,0,43816,'Endgame'),
(43749,0,2,'We''ll set flight once everyone is ready.',12,0,100,0,0,0,43837,'Endgame'),
(43749,0,3,'Patience, friends.  We will strike soon.',12,0,100,0,0,0,43838,'Endgame'),
(43749,0,4,'Hold your horses, friend.  We''ll hit them when we''re all ready.',12,0,100,0,0,0,43839,'Endgame'),
(43749,0,5,'Let''s give everyone time to gather.  We''ll need a handful of people to come with us.',12,0,100,0,0,0,43840,'Endgame'),
(43749,1,0,'Hop on a hippogryph, now''s our chance!',12,0,100,0,0,16419,43814,'Endgame'),
(43749,2,0,'Time to go!',12,0,100,0,0,0,43813,'Endgame'),
(43566,10,0,'Secure the rafters!',14,0,100,0,0,19688,43697,'Endgame'),
(43566,11,0,'I want two sharpshooters to stay behind and cover the deck.  Everyone else, use the ropes to rappel down.  Let''s give them hell!',14,0,100,0,0,19689,43698,'Endgame'),
(43566,12,0,'Hands up, greenskins!  My men will give you your new bearing.  You try anything funny and we''ll fill you with lead.',14,0,100,0,0,19690,43817,'Endgame'),
(43566,13,0,'The rest of you, follow me downstairs!',14,0,100,0,0,19691,43818,'Endgame'),
(43566,14,0,'We''ve got the explosives  in the furnace room.  Just hold them off now!',12,0,100,0,0,19692,43699,'Endgame'),
(43566,15,0,'That''s... one big orc.',12,0,100,0,0,19693,44221,'Endgame'),
(43566,16,0,'It''s about to blow, jump on the Wyverns!',14,0,100,0,0,19694,44222,'Endgame'),
(43566,17,0,'Attack!',14,0,100,0,0,0,0,'Endgame'),
(43767,0,0,'Dabu?',12,1,100,0,0,0,0,'Endgame');
