-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Last Stand (14222), Cathedral of Light's Dawn: the Northgate Rebels (41015) had no script and stood idle, so every
-- Frenzied Stalker (35627) around the cathedral door went for the player. Cata 4.3.4 SmartAI: out of combat, every
-- 2 seconds the rebel attacks the closest Frenzied Stalker (30 yards here, the Cata row had no range). The stalkers'
-- C++ AI (npc_rampaging_worgen) takes no damage from creatures and switches to the player only when hit by one.
UPDATE creature_template SET AIName='SmartAI' WHERE entry=41015 AND ScriptName='';
DELETE FROM smart_scripts WHERE entryorguid=41015 AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(41015,0,0,0,'',1,0,100,0,0,0,2000,2000,0,49,0,0,0,0,0,0,19,35627,30,0,0,0,0,0,0,'Northgate Rebel - OOC every 2 s - Attack the closest Frenzied Stalker');
