-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 24904 "The Battle for Gilneas City": talk to Krennan Aranas at the Livery Outpost to start the battle; Prince
-- Liam leads the militia through the city to Greymane Court, where Sylvanas shoots at Genn and Liam takes the arrow.
-- Broken: nothing gave the credit 38854 (no spawn, no KillCredit, no AI), so the quest could not be completed.
-- Now: C++ npc_krennan_aranas_battle / npc_prince_liam_greymane_gilneas / npc_lady_sylvanas_gilneas (ported from
-- LoA-Pandaria-Playerbots, SQL 2026_10_04_38): Krennan's "Let us take back our city!" (menu 11061) starts the march,
-- late players are teleported to Liam, and every player on the quest within 150 yd of Liam at the end gets the
-- credit. Lorna asks Krennan to yell on accept (MoP 5.4.8 SmartAI).
-- Sylvanas 38469 and King Genn 38470 had no spawns here: added at Greymane Court in the battle phase 262144 at the
-- Pandaria 5.4.8 world positions. The march holds at a district only while its Forsaken are visible to Liam; most of
-- our Forsaken there are in phase 65536, so those holds end on their 3 s minimum.
-- Texts: Cata 4.3.4 order with the BroadcastText of the existing rows; Liam's lines are groups 20-34 (his groups 1, 3
-- and 4 hold old mixed-language rows, left alone); Liam 32-34 and Sylvanas 2 from Pandaria (BT 38369-38372).
-- Revert:
--   UPDATE creature_template SET ScriptName='' WHERE entry IN (38553,38218,38469);
--   UPDATE creature_template SET AIName='' WHERE entry=37783;
--   DELETE FROM smart_scripts WHERE entryorguid=37783 AND source_type=0;
--   DELETE FROM conditions WHERE SourceTypeOrReferenceId=13 AND SourceEntry=72116;
--   DELETE FROM creature WHERE guid IN (15100011,15100012);
--   DELETE FROM creature_text WHERE comment='Battle for Gilneas City';
UPDATE creature_template SET AIName='', ScriptName='npc_krennan_aranas_battle' WHERE entry=38553;
UPDATE creature_template SET AIName='', ScriptName='npc_prince_liam_greymane_gilneas' WHERE entry=38218;
UPDATE creature_template SET AIName='', ScriptName='npc_lady_sylvanas_gilneas' WHERE entry=38469;

UPDATE creature_template SET AIName='SmartAI' WHERE entry=37783 AND ScriptName='';
DELETE FROM smart_scripts WHERE entryorguid=37783 AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(37783,0,0,0,'',19,0,100,0,24904,0,0,0,0,1,0,0,0,0,0,0,19,38553,60,0,0,0,0,0,0,'Lorna Crowley - On Quest 24904 Accept - Krennan Aranas yells "It''s time to join the fray"');

DELETE FROM conditions WHERE SourceTypeOrReferenceId=13 AND SourceEntry=72116;
INSERT INTO conditions (SourceTypeOrReferenceId,SourceGroup,SourceEntry,SourceId,ElseGroup,ConditionTypeOrReference,ConditionTarget,ConditionValue1,ConditionValue2,ConditionValue3,NegativeCondition,ErrorTextId,ScriptName,Comment) VALUES
(13,1,72116,0,0,31,0,3,38218,0,0,0,'','Shoot Liam - targets Prince Liam Greymane (battle)');

DELETE FROM creature WHERE guid IN (15100011,15100012);
INSERT INTO creature (guid,id,map,zoneId,areaId,spawnMask,phaseMask,position_x,position_y,position_z,orientation,spawntimesecs,curhealth,curmana) VALUES
(15100011,38469,654,4755,4758,1,262144,-1678.06,1611.81,20.5728,2.44346,300,0,0),
(15100012,38470,654,4755,4758,1,262144,-1743.12,1665.32,20.6206,6.05747,300,0,0);

DELETE FROM creature_text WHERE comment='Battle for Gilneas City';
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(38218,20,0,'The Forsaken think we''re weak.  A broken people.  They think we''ll roll over like a scared dog.',14,0,100,0,0,19623,0,'Battle for Gilneas City'),
(38218,21,0,'How wrong they are.  We will fight them in the fields until the last trench collapses and the last cannon is silenced.',14,0,100,0,0,19624,37893,'Battle for Gilneas City'),
(38218,22,0,'We will fight them on the streets until the last shot is fired.  And when there''s no more ammunition, we''ll crush their skulls with the stones that pave our city.',14,0,100,0,0,19625,37891,'Battle for Gilneas City'),
(38218,23,0,'We will fight them in the alleys, until our knuckles are skinned and bloody and our rapiers lay on the ground shattered.',14,0,100,0,0,19626,37892,'Battle for Gilneas City'),
(38218,24,0,'And if we find ourselves surrounded and disarmed... wounded and without hope... we will lift our heads in defiance and spit in their faces.',14,0,100,25,0,19627,37895,'Battle for Gilneas City'),
(38218,25,0,'But we will... NEVER SURRENDER!!!!!',14,0,100,0,0,19628,37896,'Battle for Gilneas City'),
(38218,26,0,'FOR GILNEAS!!!',14,0,100,0,0,19651,37897,'Battle for Gilneas City'),
(38218,27,0,'Attack!',12,0,100,0,0,0,0,'Battle for Gilneas City'),
(38218,28,0,'Push them back!',12,0,100,0,0,0,38496,'Battle for Gilneas City'),
(38218,29,0,'Abominations are blocking the way towards the military district!  This won''t be easy.',12,0,100,0,0,19609,38362,'Battle for Gilneas City'),
(38218,30,0,'You''re a sight for sore eyes, Lorna.  Let''s get those cannons manned!  The rest of you, lure the abominations into the open!',14,0,100,0,0,19610,0,'Battle for Gilneas City'),
(38218,31,0,'Crowley''s troops are up ahead!  Press on!',14,0,100,0,0,19611,0,'Battle for Gilneas City'),
(38415,0,0,'He''s too strong!  Use the catapults to bring him down!',14,0,100,0,0,19499,0,'Battle for Gilneas City'),
(38415,1,0,'Let us join your father''s force''s, Liam.  They''ll need our help against Sylvanas.',14,0,100,0,0,19500,0,'Battle for Gilneas City'),
(38426,0,0,'The villagers were thankful to have Emberstone back.  They brought us a little something to help against the Forsaken!',12,0,100,0,0,19684,38322,'Battle for Gilneas City'),
(38469,0,0,'Enough!',14,0,100,0,0,23517,0,'Battle for Gilneas City'),
(38469,1,0,'Let''s see how brave Gilneas gets on without its stubborn leader!',14,0,100,0,0,0,0,'Battle for Gilneas City'),
(38470,0,0,'Block their retreat, Liam!  We''ve got them right where we want them!',14,0,100,0,0,19725,0,'Battle for Gilneas City'),
(38470,1,0,'SYLVANAS!!',14,0,100,0,0,19726,38365,'Battle for Gilneas City'),
(38470,2,0,'LIAM!!  NO!!!',14,0,100,0,0,19727,38485,'Battle for Gilneas City'),
(38218,32,0,'FATHER!!!',14,0,100,0,0,19612,38369,'Battle for Gilneas City'),
(38218,33,0,'We did it, father...',12,0,100,0,0,0,38371,'Battle for Gilneas City'),
(38218,34,0,'We took back our city... we took back...',12,0,100,0,0,0,38372,'Battle for Gilneas City'),
(38469,2,0,'Such a waste.  That arrow''s poison was not meant to be wasted on your whelp.  We''ll meet again, Genn!',12,0,100,0,0,0,38370,'Battle for Gilneas City');
