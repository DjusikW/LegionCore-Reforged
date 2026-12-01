-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Sacrifices (14212), Cathedral of Light's Dawn: the Northgate Rebels (36057) had four smart_scripts rows but an empty
-- AIName, so the rows never ran and the rebels stood idle while the Bloodfang Stalkers chased the player to the door.
-- Cata 4.3.4 SmartAI: in combat Shoot (6660) every 2.3-3.9 s, Cleave (15496) at 0-5 yards every 12-14.5 s.
UPDATE creature_template SET AIName='SmartAI' WHERE entry=36057 AND ScriptName='';
DELETE FROM smart_scripts WHERE entryorguid=36057 AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(36057,0,0,0,'',0,0,100,0,0,0,2300,3900,0,11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,0,'Northgate Rebel - In Combat - Cast Shoot'),
(36057,0,1,0,'',9,0,100,0,0,5,12000,14500,0,11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Northgate Rebel - Within 0-5 Range - Cast Cleave');
