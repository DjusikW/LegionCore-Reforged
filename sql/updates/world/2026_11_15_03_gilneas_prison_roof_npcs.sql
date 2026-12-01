-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas City prison roof (By the Skin of His Teeth, 14154): Vincent Hersham kneeling over the wounded Sean Dempsey
-- and a Slain Guard on the roof had no spawn. Cata 4.3.4 spawns; phases of our roof spawns (Crowley 2, Slain Guard 7).
-- Kneel / feign death come from their creature_template_addon.
DELETE FROM creature WHERE guid IN (15100001,15100002);
INSERT INTO creature (guid,id,map,zoneId,areaId,spawnMask,phaseMask,PhaseId,modelid,equipment_id,position_x,position_y,position_z,orientation,spawntimesecs,spawndist,MovementType) VALUES
(15100001,35123,654,4755,4762,1,2,'',0,0,-1682.8,1441.26,52.37,5.48033,300,0,0), -- Vincent Hersham
(15100002,39095,654,4755,4762,1,7,'',0,0,-1669.83,1435.02,52.37,0.453786,300,0,0); -- Slain Guard
-- Vincent Hersham tends the wounded Dempsey during the event: immune to players and creatures (256 | 512), so the
-- event worgen do not pull him into the fight.
UPDATE creature_template SET unit_flags=unit_flags|768 WHERE entry=35123;
