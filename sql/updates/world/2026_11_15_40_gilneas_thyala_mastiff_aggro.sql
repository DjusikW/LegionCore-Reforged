-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 14386 "Leader of the Pack" (Duskhaven, Gilneas): the Mastiff Whistle releases Attack Mastiffs 36409 to take down
-- Dark Ranger Thyala 36312 ("You don't want to engage her alone"). Broken: Thyala (elite, 5x health) kept hitting the
-- player while the mastiffs bit her, so the player died. Now every 2 s in combat she multiplies her threat on each
-- mastiff within 40 yd by 11 (SMART_ACTION_THREAT_SINGLE_PCT +1000%), so the pack holds her.
-- Revert: DELETE FROM smart_scripts WHERE entryorguid=36312 AND source_type=0 AND id=1;
DELETE FROM smart_scripts WHERE entryorguid=36312 AND source_type=0 AND id=1;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,action_type,action_param1,action_param2,target_type,target_param1,target_param2,comment) VALUES
(36312,0,1,0,0,0,100,0,1000,1000,2000,2000,13,1000,0,11,36409,40,'Dark Ranger Thyala - IC - threat on Attack Mastiffs +1000%');
