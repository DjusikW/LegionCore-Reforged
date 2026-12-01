-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 14395 "Gasping for Breath" (Duskhaven, Gilneas): carry Drowning Watchmen out of the flooded area.
-- Broken: Drowning Watchman 36440 had a SmartAI row on the gossip event (credit 36450) but an empty AIName, while
-- the quest runs through spellclick 68735 (vehicle kit 520 on the player), so nothing gave the credit.
-- Now: C++ npc_drowning_watchman (ported from LoA-Pandaria-Playerbots, SQL 2026_10_04_36): the watchman boards the
-- player; standing on dry land with him gives credit 36450 and one of his three thank-you lines.
-- The texts were only in group 3 here (with a German duplicate); groups 0-2 are added, group 3 is left alone.
-- Revert:
--   UPDATE creature_template SET ScriptName='' WHERE entry=36440;
--   DELETE FROM creature_text WHERE CreatureID=36440 AND GroupID IN (0,1,2);
--   INSERT INTO smart_scripts (entryorguid,source_type,id,link,event_type,event_chance,action_type,action_param1,target_type,comment)
--     VALUES (36440,0,0,0,64,100,33,36450,7,'Give me quest credit for Gasping for breath.');
DELETE FROM smart_scripts WHERE entryorguid=36440 AND source_type=0;
UPDATE creature_template SET AIName='', ScriptName='npc_drowning_watchman' WHERE entry=36440;

DELETE FROM creature_text WHERE CreatureID=36440 AND GroupID IN (0,1,2);
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(36440,0,0,'I ... I thought I was ending. Thanks.',12,0,100,0,0,0,36418,'Drowning Watchman - saved'),
(36440,1,0,'Thank you... *gasp*   I owe you my life.',12,0,100,0,0,0,36417,'Drowning Watchman - saved'),
(36440,2,0,'The land gave way from under our feet...  I thought I was dead.  I owe you one.',12,0,100,0,0,0,36419,'Drowning Watchman - saved');
