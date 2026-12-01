-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas: SmartAI and texts of the Cataclysm 4.3.4 world DB (TDB 434.22011) for NPCs that had no script here.
-- Quest dialogues (Gwen Armstead, Krennan Aranas, King Genn Greymane, Lord Godfrey, Melinda Hammond), the
-- earthquake after Leader of the Pack (14386, spell 69027), Liam's reaction (68558 -> 68559), Celestine's channel,
-- combat abilities of Forsaken Castaway, Vilebrood Skitterer, Forsaken Infantry, Lord Walden, Baron Ashbury,
-- Howling Banshee; Forsaken Invaders attack the nearby defenders.
-- Cata creature GUID targets mapped to our spawns: Gwen Armstead 255442 -> 149048, Melinda Hammond 255676 -> 388385.
-- Time to Regroup (14294): the Cata scene ran one action list on each speaker; Lord Darius Crowley (35552) has a
-- C++ AI here, so King Genn Greymane (35911) runs the whole scene (same timings) and makes Crowley (148861) and
-- Prince Liam (148800) speak with SIMPLE_TALK. Texts go through BroadcastTextID (localized by the client DB2).
UPDATE creature_template SET AIName='SmartAI' WHERE entry IN (34571,35112,36132,35115,36290,36140,35873,34511,36488,36813,37692,37733,37735,37757,35911) AND ScriptName='';
DELETE FROM smart_scripts WHERE source_type=0 AND entryorguid IN (34571,35112,36132,35115,36290,36140,35873,34511,36488,36813,37692,37733,37735,37757,35911);
DELETE FROM smart_scripts WHERE source_type=9 AND entryorguid=3591100;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(34511,0,0,0,'',1,0,100,0,1000,1000,10000,10000,0,49,0,0,0,0,0,0,19,36211,10,0,0,0,0,0,0,'When out of combat and timer at the begining between 1000 and 1000 ms (and later repeats every 10000 and 10000 ms) - Self: Attack Closest alive creature Duskhaven Watchman (36211) in 10 yards //'),
(34571,0,0,0,'',38,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,12,0,0,0,0,0,0,0,0,'On data 0 set to 0 - storedTarget[0]: Talk 0 //'),
(35112,0,0,0,'',38,0,100,0,0,1,0,0,0,67,0,5000,5000,0,0,0,0,0,0,0,0,0,0,0,0,'On data 0 set to 1 - Trigger timed event #0 in 5000 - 5000 ms //'),
(35112,0,1,0,'',59,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,12,0,0,0,0,0,0,0,0,'On timed event 0 triggered - storedTarget[0]: Talk 0 //'),
(35115,0,0,1,'',19,0,100,0,24930,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'When player accepts quest 24930 - Action invoker: Talk 0 //'),
(35115,0,1,2,'',61,0,100,0,0,0,0,0,0,64,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Linked - Self: Target_0 = Action invoker //'),
(35115,0,2,3,'',61,0,100,0,0,0,0,0,0,100,0,0,0,0,0,0,11,35112,10,0,0,0,0,0,0,'Linked - Self: Send stored target 0 to Creature King Genn Greymane (35112) in 10 yd //'),
(35115,0,3,0,'',61,0,100,0,0,0,0,0,0,45,0,1,0,0,0,0,11,35112,10,0,0,0,0,0,0,'Linked - Creature King Genn Greymane (35112) in 10 yd: Set creature data #0 to 1 //'),
(35873,0,0,0,'',25,0,100,0,0,0,0,0,0,11,13236,2,0,0,0,0,1,0,0,0,0,0,0,0,0,'On reset (e.g. after reaching home) - Self: Cast spell 13236 on Self //'),
(36132,0,0,1,'',20,0,100,0,14313,0,0,0,0,64,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'When player rewards quest 14313 - Self: Target_0 = Action invoker //'),
(36132,0,1,2,'',61,0,100,0,0,0,0,0,0,100,0,0,0,0,0,0,10,149048,0,0,0,0,0,0,0,'Linked - Self: Send stored target 0 to Creature Gwen Armstead 34571 (255442) //'),
(36132,0,2,3,'',61,0,100,0,0,0,0,0,0,45,0,0,0,0,0,0,10,149048,0,0,0,0,0,0,0,'Linked - Creature Gwen Armstead 34571 (255442): Set creature data #0 to 0 //'),
(36132,0,3,0,'',61,0,100,0,0,0,0,0,0,67,0,6000,6000,0,0,0,0,0,0,0,0,0,0,0,0,'Linked - Trigger timed event #0 in 6000 - 6000 ms //'),
(36132,0,4,0,'',59,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'On timed event 0 triggered - Self: Talk 0 //'),
(36140,0,0,0,'',8,0,100,0,68558,0,0,0,0,11,68559,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'On spell 68558 hit  - Self: Cast spell 68559 on Action invoker //'),
(36290,0,0,1,'',20,0,100,0,14386,0,0,0,0,11,69027,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'When player rewards quest Leader of the Pack (14386) - Self: Cast spell 69027 on Action invoker //'),
(36290,0,1,2,'',61,0,100,0,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Linked - Self: Talk 0 //'),
(36290,0,2,0,'',61,0,100,0,0,0,0,0,0,84,0,0,0,0,0,0,10,388385,0,0,0,0,0,0,0,'Linked - Creature Melinda Hammond 36291 (255676): Talk 0 //'),
(36488,0,0,0,'',0,0,100,0,6000,9000,18000,27000,0,11,75395,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Forsaken Castaway - In Combat - Cast ''Planked'''),
(36813,0,0,0,'',0,0,100,0,5000,6000,18500,21500,0,11,744,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Vilebrood Skitterer - In Combat - Cast ''Poison'''),
(37692,0,0,0,'',0,0,100,0,2500,4500,12000,13000,0,11,57846,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Forsaken Infantry - In Combat - Cast ''Heroic Strike'''),
(37733,0,0,0,'',0,0,100,0,4000,7000,15000,19000,0,11,75359,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Lord Walden - In Combat - Cast ''Seasoned Brandy'''),
(37735,0,0,1,'',2,0,100,1,0,30,0,0,0,11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Baron Ashbury - Between 0-30% Health - Cast ''Enrage'' (No Repeat)'),
(37735,0,1,0,'',61,0,100,1,0,30,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Baron Ashbury - Between 0-30% Health - Say Line 0 (No Repeat)'),
(37757,0,0,0,'',0,0,100,0,0,0,3400,4700,0,11,9613,64,0,0,0,0,2,0,0,0,0,0,0,0,0,'Howling Banshee - In Combat - Cast ''Shadow Bolt'''),
(37757,0,1,0,'',0,0,100,0,8000,12000,25000,27000,0,11,75438,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Howling Banshee - In Combat - Cast ''Banshee Screech'''),
(35911,0,0,1,'',20,0,100,0,14294,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'King Genn Greymane - On quest Time to Regroup rewarded - Talk 0'),
(35911,0,1,0,'',61,0,100,0,0,0,0,0,0,80,3591100,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'King Genn Greymane - Linked - Start the regroup scene'),
(3591100,9,0,0,'',0,0,100,0,8000,8000,0,0,0,84,0,0,0,0,0,0,10,148861,35552,0,0,0,0,0,0,'Regroup scene - Lord Darius Crowley says 0'),
(3591100,9,1,0,'',0,0,100,0,8000,8000,0,0,0,84,0,0,0,0,0,0,10,148800,35551,0,0,0,0,0,0,'Regroup scene - Prince Liam Greymane says 0'),
(3591100,9,2,0,'',0,0,100,0,6000,6000,0,0,0,84,1,0,0,0,0,0,10,148861,35552,0,0,0,0,0,0,'Regroup scene - Lord Darius Crowley says 1'),
(3591100,9,3,0,'',0,0,100,0,9000,9000,0,0,0,84,2,0,0,0,0,0,10,148861,35552,0,0,0,0,0,0,'Regroup scene - Lord Darius Crowley says 2'),
(3591100,9,4,0,'',0,0,100,0,8000,8000,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Regroup scene - King Genn Greymane says 1');

DELETE FROM creature_text WHERE (CreatureID,GroupID) IN ((34571,0),(35112,0),(35115,0),(35911,0),(35911,1),(36132,0),(36290,0),(36291,0),(37735,0),(35551,0));
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(34571,0,0,'Welcome back, $n.  You were fortunate.  Krennan''s treatment doesn''t always work this well on people who''ve had the Curse as long as you.',12,0,100,1,0,0,36618,'Gwen Armstead to Player'),
(35112,0,0,'Enough!  I''ve made up my mind.  We need Crowley on our side.',12,0,100,0,0,0,38602,'King Genn Greymane to Player'),
(35115,0,0,'We ought to leave Crowley in prison with those beasts!',12,0,100,0,0,0,38601,'Lord Godfrey to Player'),
(35551,0,0,'I''ll stay behind with the Royal Guard, father.  It is my duty to Gilneas.',12,0,100,1,0,19696,36106,'Prince Liam Greymane to Player'),
(35911,0,0,'If we can make it past the gates into Duskhaven we''ll be safe.  The eastern mountains are virtually impassable.',12,0,100,1,0,19696,36107,'King Genn Greymane to Player'),
(35911,1,0,'We were fools to take up arms against each other, Darius.  The worgen would''ve never stood a chance.',12,0,100,1,0,19696,36108,'King Genn Greymane to Player'),
(36132,0,0,'Do exercise caution.  Don''t expect anyone to invite you to their homes just yet.  But at least they won''t shoot you outright.',12,0,100,1,0,0,36617,'Krennan Aranas to Player'),
(36290,0,0,'Hold your positions, men!',14,0,100,0,0,0,36632,'Lord Godfrey to Player'),
(36291,0,0,'What''s happening?!',12,0,100,430,0,0,36633,'Melinda Hammond to Player'),
(37735,0,0,'%s becomes enraged!',16,0,100,0,0,0,10677,'combat Enrage');
