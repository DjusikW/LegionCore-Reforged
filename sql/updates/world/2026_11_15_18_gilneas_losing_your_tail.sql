-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 24616 "Losing Your Tail" (Stormglen, Gilneas): the player walks into the Dark Scout's Freezing Trap on the
-- road, the scout appears and winds up an Aimed Shot, Belysra's Talisman (70797) frees the player, who kills her.
-- Broken: the Dark Scout 37953 was a static mob (guid 149392) with no AI; no trap, no ambush, and the talisman
-- had nothing to hit.
-- Now (after LoA-Pandaria-Playerbots 2026_10_04_35 and _40, MoP 5.4.8 SmartAI): the trigger 35374 on the road
-- (our guid 149086 = Pandaria 219500, same position) makes a player with 24616 cast Freezing Trap Effect 70794
-- (stun + summon the scout), once per player (no scout within 30 yd, not already trapped, 5 s cooldown); the
-- scout says her line, shows the talisman hint and casts Aimed Shot on her summoner; the talisman interrupts it,
-- frees the player and makes her attackable. The static scout is removed. The trigger keeps phase 16384: our
-- Stormglen spawns (Liam, survivors) are in 16384, not in Pandaria's 131072.
-- Revert:
--   UPDATE creature_template SET AIName='' WHERE entry IN (35374,37953);
--   DELETE FROM smart_scripts WHERE entryorguid IN (-149086,37953) AND source_type=0;
--   DELETE FROM conditions WHERE (SourceTypeOrReferenceId=22 AND SourceEntry=-149086) OR (SourceTypeOrReferenceId=13 AND SourceEntry=70797);
--   DELETE FROM creature_text WHERE CreatureID=37953 AND GroupID IN (0,1,2);
--   INSERT INTO creature (guid,id,map,zoneId,areaId,spawnMask,phaseMask,position_x,position_y,position_z,orientation,spawntimesecs) VALUES
--     (149392,37953,654,4714,4730,1,16384,-2239.28,1424.67,-22.82,0,300);  -- full row below
-- INSERT INTO `creature` VALUES (149392,37953,654,4714,4730,1,16384,'',0,0,-2239.28,1424.67,-22.819,6.08149,300,0,0,126,289,0,0,0,0,0,0,0,0,0,0,0,0,0);
UPDATE creature_template SET AIName='SmartAI' WHERE entry IN (35374,37953) AND ScriptName='';

DELETE FROM creature_addon WHERE guid=149392;
DELETE FROM creature WHERE guid=149392 AND id=37953;

DELETE FROM smart_scripts WHERE entryorguid IN (-149086,37953) AND source_type=0;
INSERT INTO smart_scripts (entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1,event_param2,event_param3,event_param4,event_param5,action_type,action_param1,action_param2,action_param3,action_param4,action_param5,action_param6,target_type,target_param1,target_param2,target_param3,target_param4,target_x,target_y,target_z,target_o,comment) VALUES
(-149086,0,0,0,'',10,0,100,0,1,25,5000,5000,0,85,70794,2,0,0,0,0,7,0,0,0,0,0,0,0,0,'Losing Your Tail trap trigger - OOC LOS player (quest 24616 taken, no scout near) - Invoker Cast Freezing Trap Effect'),
(37953,0,0,1,'',54,0,100,0,0,0,0,0,0,59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Just Summoned - Set Run'),
(37953,0,1,2,'',61,0,100,0,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Just Summoned - Say Line 1 (Such easy prey)'),
(37953,0,2,3,'',61,0,100,0,0,0,0,0,0,1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Just Summoned - Boss Emote Line 2 (use the talisman)'),
(37953,0,3,0,'',61,0,100,0,0,0,0,0,0,18,898,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Just Summoned - Set Unit Flags (non attackable, immune)'),
(37953,0,4,0,'',60,0,100,1,3500,3500,0,0,0,11,70796,0,0,0,0,0,23,0,0,0,0,0,0,0,0,'Dark Scout - 3.5 s after summon - Cast Aimed Shot on summoner'),
(37953,0,5,6,'',8,0,100,1,70797,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Spellhit Belysra''s Talisman - Say Line 0 (How did you--?!)'),
(37953,0,6,7,'',61,0,100,0,0,0,0,0,0,92,0,70796,1,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Spellhit Belysra''s Talisman - Interrupt Aimed Shot'),
(37953,0,7,8,'',61,0,100,0,0,0,0,0,0,19,898,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Spellhit Belysra''s Talisman - Remove Unit Flags'),
(37953,0,8,9,'',61,0,100,0,0,0,0,0,0,28,70794,0,0,0,0,0,23,0,0,0,0,0,0,0,0,'Dark Scout - On Spellhit Belysra''s Talisman - Free summoner from Freezing Trap'),
(37953,0,9,0,'',61,0,100,0,0,0,0,0,0,49,0,0,0,0,0,0,23,0,0,0,0,0,0,0,0,'Dark Scout - On Spellhit Belysra''s Talisman - Attack summoner'),
(37953,0,10,0,'',7,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,'Dark Scout - On Evade - Despawn');

DELETE FROM conditions WHERE (SourceTypeOrReferenceId=22 AND SourceEntry=-149086) OR (SourceTypeOrReferenceId=13 AND SourceEntry=70797);
INSERT INTO conditions (SourceTypeOrReferenceId,SourceGroup,SourceEntry,SourceId,ElseGroup,ConditionTypeOrReference,ConditionTarget,ConditionValue1,ConditionValue2,ConditionValue3,NegativeCondition,ErrorTextId,ScriptName,Comment) VALUES
(22,1,-149086,0,0,9,0,24616,0,0,0,0,'','Losing Your Tail trap - invoker has quest 24616 taken'),
(22,1,-149086,0,0,29,0,37953,30,0,1,0,'','Losing Your Tail trap - no Dark Scout within 30 yd of the invoker'),
(22,1,-149086,0,0,1,0,70794,0,0,1,0,'','Losing Your Tail trap - invoker not already trapped (Freezing Trap Effect)'),
(13,2,70797,0,0,31,0,3,37953,0,0,0,'','Belysra''s Talisman effect 1 - targets Dark Scout');

DELETE FROM creature_text WHERE CreatureID=37953 AND GroupID IN (0,1,2);
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(37953,0,0,'How did you--?!  It doesn''t matter -- I don''t need a trap to defeat you.',12,0,100,0,0,0,37673,'Dark Scout - talisman used'),
(37953,1,0,'Such easy prey.  Sylvanas will be most pleased!',12,0,100,0,0,0,37672,'Dark Scout - ambush'),
(37953,2,0,'Use Belysra''s Talisman to escape before the Dark Scout shoots you!',41,0,100,0,0,0,37674,'Dark Scout - talisman hint');
