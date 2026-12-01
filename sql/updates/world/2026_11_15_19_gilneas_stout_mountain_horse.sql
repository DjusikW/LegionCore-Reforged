-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Stout Mountain Horse 38765 rides: 14465 "To Greymane Manor" (Gwen Armstead, Duskhaven -> Greymane Manor) and
-- 24677 "Flank the Forsaken" (Lord Hewell -> Livery Outpost). Both summon the horse with 72772 (the summoner rides).
-- Broken: nothing cast 72772 (Gwen 36452 and Lord Hewell 38764 had no AI, Hewell had no gossip flag or menu), the
-- horse had VehicleId 0 and no paths, so both were long runs.
-- Now (after LoA-Pandaria-Playerbots 2026_10_04_37 and _42; Pandaria 5.4.8 world DB: VehicleId 542, Gwen's SmartAI,
-- path 38765): Gwen summons the horse on accepting 14465, Hewell's "I need a horse." summons it for 24677, and the
-- C++ npc_stout_mountain_horse drives path 38765 (15 points, opens the Duskhaven gates at points 3 and 13) or
-- 387650 (76 points), then sets the rider down.
-- Revert:
--   UPDATE creature_template SET VehicleId=0, AIName='', ScriptName='' WHERE entry=38765;
--   UPDATE creature_template SET AIName='' WHERE entry IN (36452,38764);
--   UPDATE creature_template SET npcflag=0, gossip_menu_id=0 WHERE entry=38764;
--   DELETE FROM smart_scripts WHERE entryorguid IN (36452,38764,38765) AND source_type=0;
--   DELETE FROM waypoints WHERE entry IN (38765,387650);
UPDATE creature_template SET VehicleId=542, AIName='', ScriptName='npc_stout_mountain_horse' WHERE entry=38765;
DELETE FROM smart_scripts WHERE entryorguid=38765 AND source_type=0;

-- Gwen Armstead: summon the horse on accepting 14465 (Pandaria 5.4.8 SmartAI).
UPDATE creature_template SET AIName='SmartAI' WHERE entry=36452 AND ScriptName='';
DELETE FROM smart_scripts WHERE entryorguid=36452 AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(36452,0,0,0,'',19,0,100,0,14465,0,0,0,0,85,72772,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Gwen Armstead - On Quest Accept 14465 - Invoker Cast Summon Stout Mountain Horse');

-- Lord Hewell: "I need a horse." summons it for 24677.
UPDATE creature_template SET npcflag=npcflag|1, gossip_menu_id=11079, AIName='SmartAI' WHERE entry=38764 AND ScriptName='';
DELETE FROM smart_scripts WHERE entryorguid=38764 AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(38764,0,0,1,'',62,0,100,0,11079,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lord Hewell - On Gossip Select - Close Gossip'),
(38764,0,1,0,'',61,0,100,0,0,0,0,0,0,85,72772,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Lord Hewell - On Gossip Select - Invoker Cast Summon Stout Mountain Horse');

DELETE FROM waypoints WHERE entry IN (38765,387650);
INSERT INTO waypoints (entry,pointid,position_x,position_y,position_z,point_comment) VALUES
(38765,1,-1870.36,2282.73,42.32,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,2,-1852.05,2302.51,41.83,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,3,-1829.29,2323.74,37.55,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,4,-1818.32,2332.8,36.37,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,5,-1801.58,2344.71,35.77,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,6,-1792.48,2352.44,36.52,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,7,-1787.74,2359.6,38,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,8,-1781.81,2383.18,43.27,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,9,-1777.55,2423.56,55.68,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,10,-1770.01,2447.47,62.25,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,11,-1754.47,2464.13,69.36,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,12,-1710.82,2466.15,82.81,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,13,-1691.46,2493.66,95.2,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,14,-1682.62,2507.22,97.79,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(38765,15,-1669.61,2519.56,97.89,'Stout Mountain Horse - 14465 Duskhaven to Greymane Manor'),
(387650,1,-2043.51,971.751,70.0641,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,2,-2051.27,960.127,70.0962,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,3,-2054.27,951.06,70.0172,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,4,-2049.76,945.173,69.9058,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,5,-2037.85,942.373,68.8608,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,6,-2024.34,938.771,65.8467,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,7,-2010.33,929.75,61.5077,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,8,-2002.81,920.062,58.8925,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,9,-1995.87,902.164,57.1566,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,10,-1991.55,891.491,57.8934,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,11,-1980.98,871.16,63.5979,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,12,-1972.82,863.64,64.4,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,13,-1946.91,857.269,65.3255,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,14,-1933.24,857.888,69.4688,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,15,-1912.38,860.041,75.408,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,16,-1895.56,863.66,80.0938,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,17,-1885.44,872.751,81.9168,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,18,-1878.03,896.832,81.101,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,19,-1876.78,907.252,80.0149,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,20,-1875.41,938.711,78.4323,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,21,-1876.2,953.704,77.6575,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,22,-1881.51,969.001,76.7696,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,23,-1887.66,982.358,75.8184,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,24,-1882.21,998.779,72.8388,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,25,-1880.43,1015.48,68.6976,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,26,-1875,1034.73,63.7603,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,27,-1866,1049.49,60.2971,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,28,-1860.66,1058.53,58.0102,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,29,-1853.13,1077.48,52.8661,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,30,-1850.45,1098.29,47.5895,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,31,-1845.46,1119.29,42.0725,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,32,-1846.62,1140.24,37.3987,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,33,-1849.3,1161.06,33.307,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,34,-1855.24,1191.97,26.7668,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,35,-1858.99,1211.97,23.4134,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,36,-1857.08,1224.13,22.2441,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,37,-1855.33,1224.98,22.1217,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,38,-1832.74,1203.03,19.7035,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,39,-1816.36,1189.94,19.7795,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,40,-1798.55,1178.88,20.755,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,41,-1783.45,1171.8,21.8187,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,42,-1763.66,1164.79,24.3709,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,43,-1745.48,1158.22,26.9495,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,44,-1731.23,1150.99,27.2255,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,45,-1711.28,1144.5,25.9203,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,46,-1698.47,1140.45,25.6273,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,47,-1680.45,1129.74,26.0414,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,48,-1666.59,1122.15,27.1156,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,49,-1657.23,1117.41,27.7283,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,50,-1639.72,1112.05,29.1036,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,51,-1629.23,1112.32,29.1893,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,52,-1608.44,1114.89,30.087,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,53,-1598.07,1116.51,30.225,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,54,-1577.25,1119.26,30.3166,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,55,-1564.35,1120.15,30.241,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,56,-1542.24,1117.42,30.2171,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,57,-1532.27,1111.27,30.0303,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,58,-1521.59,1101.39,29.4908,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,59,-1505.32,1089.47,29.0793,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,60,-1489.19,1083.18,29.6792,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,61,-1473.93,1081.27,29.7116,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,62,-1460.47,1081.21,29.2542,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,63,-1440.07,1082.5,29.0997,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,64,-1419.61,1087.15,28.8834,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,65,-1400.19,1095.03,29.7621,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,66,-1390.87,1099.86,29.9771,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,67,-1372.74,1110.42,30.4781,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,68,-1355.68,1116.74,31.9977,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,69,-1336.96,1119.93,34.6389,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,70,-1319.93,1124.14,36.7613,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,71,-1315.68,1131.31,37.1873,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,72,-1320.67,1135.37,36.9177,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,73,-1334.59,1151.08,36.0186,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,74,-1347.96,1167.27,34.7997,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,75,-1361.64,1183.2,34.8543,'Stout Mountain Horse - 24677 Hewell to Livery Outpost'),
(387650,76,-1383.54,1209.61,35.5577,'Stout Mountain Horse - 24677 Hewell to Livery Outpost');
