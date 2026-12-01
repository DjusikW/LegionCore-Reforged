-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Sacrifices (14212), Cathedral of Light's Dawn: the Northgate Rebels (36057) shot only what attacked them, so the
-- Bloodfang Stalkers (35229, npc_bloodfang_stalker_c1) that chased the player to the door stayed on the player.
-- Now every rebel attacks the closest stalker within 25 yards and, every 3-4 s, taunts (37548, NPC Taunt) every
-- stalker within 10 yards. The stalker AI fakes its swings at a rebel below 90% health, so the fight holds.
-- Plus 2 rebels at the door by Tobias Mistmantle (Cata 4.3.4 positions, not in our DB). All in phase 8, the
-- phase the player has during 14212 (spell_area 72872 from 14293 to 14221), like the stalkers and Tobias.
DELETE FROM creature WHERE guid IN (15100040,15100041);
INSERT INTO creature (guid,id,map,zoneId,areaId,spawnMask,phaseMask,PhaseId,modelid,equipment_id,position_x,position_y,position_z,orientation,spawntimesecs,spawndist,MovementType) VALUES
(15100040,36057,654,4755,4759,1,8,'',0,0,-1521.9,1579.77,26.62,5.609,300,0,0),
(15100041,36057,654,4755,4759,1,8,'',0,0,-1526.02,1585.35,26.62,1.502,300,0,0);
DELETE FROM smart_scripts WHERE entryorguid=36057 AND source_type=0 AND id IN (2,3);
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(36057,0,2,0,'',1,0,100,0,1000,2000,2000,2000,0,49,0,0,0,0,0,0,19,35229,25,0,0,0,0,0,0,'Northgate Rebel - OOC every 2 s - Attack the closest Bloodfang Stalker'),
(36057,0,3,0,'',60,0,100,0,1000,2000,3000,4000,0,11,37548,2,0,0,0,0,9,35229,0,10,0,0,0,0,0,'Northgate Rebel - Every 3-4 s - Taunt Bloodfang Stalkers within 10 yards');
