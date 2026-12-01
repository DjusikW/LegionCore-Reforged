-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Cathedral of Light's Dawn, Gilneas City (Never Surrender, Sometimes Retreat): 14 Northgate Rebels (36057) stand
-- guard in the Cata 4.3.4 DB, 5 here, none in the hall by Lord Darius Crowley. The Cata spawns farther than 9 yards
-- from ours (8), in our phase of the rebels (8), default equipment. GUIDs 15100003+.
DELETE FROM creature WHERE guid BETWEEN 15100003 AND 15100020;
INSERT INTO creature (guid,id,map,zoneId,areaId,spawnMask,phaseMask,PhaseId,modelid,equipment_id,position_x,position_y,position_z,orientation,spawntimesecs,spawndist,MovementType) VALUES
(15100003,36057,654,4755,4759,1,8,'',0,0,-1537.35,1610.78,20.5689,3.11985,300,0,0),
(15100004,36057,654,4755,4759,1,8,'',0,0,-1543.22,1593.94,26.6217,5.11352,300,0,0),
(15100005,36057,654,4755,4759,1,8,'',0,0,-1536.83,1591.83,26.6219,2.32564,300,0,0),
(15100006,36057,654,4755,4759,1,8,'',0,0,-1513.15,1597.8,20.5689,1.5708,300,0,0),
(15100007,36057,654,4755,4759,1,8,'',0,0,-1523.64,1567.74,26.6218,6.27488,300,0,0),
(15100008,36057,654,4755,4759,1,8,'',0,0,-1506.04,1563.99,20.5689,3.2827,300,0,0),
(15100009,36057,654,4755,4759,1,8,'',0,0,-1578.75,1528.74,29.3415,0.890118,300,0,0),
(15100010,36057,654,4755,4759,1,8,'',0,0,-1588.89,1539.08,29.3359,0.663225,300,0,0);
