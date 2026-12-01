-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas (zones 4714, 4755) quests checked against the Cataclysm 4.3.4 world DB (zone-quests-vs-ref.js).
-- Marcus (37803), giver and turn-in of Slaves to No One (24674), had no spawn: Cata spawn, in the phase of the
-- Battle for Gilneas camp around him (Lorna Crowley, Gilnean Militia: phaseMask 278528). GUIDs 15100000+.
DELETE FROM creature WHERE guid=15100000;
INSERT INTO creature (guid,id,map,zoneId,areaId,spawnMask,phaseMask,PhaseId,modelid,equipment_id,position_x,position_y,position_z,orientation,spawntimesecs,spawndist,MovementType) VALUES
(15100000,37803,654,4714,4842,1,278528,'',0,0,-1371.58,1207.51,35.6669,5.09315,300,0,0);

-- Invasion (14321): accepting it at the Slain Watchman (36205) summons the Forsaken Assassin ambush (68492 ->
-- 68491 summons 36207), as in the Cata SmartAI. The watchman had no script here.
UPDATE creature_template SET AIName='SmartAI' WHERE entry=36205 AND ScriptName='';
DELETE FROM smart_scripts WHERE entryorguid=36205 AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_x,target_y,target_z,target_o,comment) VALUES
(36205,0,0,0,19,0,100,0,14321,0,0,0,11,68492,2,0,0,0,0,7,0,0,0,0,0,0,0,'Slain Watchman - On quest Invasion accepted - Cast Forcecast Summon Forsaken Assassin on invoker');
