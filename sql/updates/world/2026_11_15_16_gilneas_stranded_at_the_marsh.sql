-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 24468 "Stranded at the Marsh" (Gilneas): kill 5 Swamp Crocolisks 37078 that keep the Crash Survivors busy.
-- Broken: the crocolisk had no spawns at all and the Crash Survivor 37067 had no AI, so the quest could not be done.
-- Now: C++ npc_crash_survivor (ported from LoA-Pandaria-Playerbots, SQL 2026_10_04_36; MoP 5.4.8 SmartAI 37067):
-- every survivor summons a crocolisk and fights it; when a player kills it the survivor thanks him and runs to
-- the crash site, then respawns with a new crocolisk. Texts BT 36909-36912 added as group 0 (group 3 left alone).
-- Revert:
--   UPDATE creature_template SET ScriptName='' WHERE entry=37067;
--   DELETE FROM creature_text WHERE CreatureID=37067 AND GroupID=0;
UPDATE creature_template SET AIName='', ScriptName='npc_crash_survivor' WHERE entry=37067;

DELETE FROM creature_text WHERE CreatureID=37067 AND GroupID=0;
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(37067,0,0,'You got here just in time.  Thanks!',12,0,100,0,0,0,36909,'Crash Survivor - saved'),
(37067,0,1,'I wasn''t ready to die in a marsh.  Thanks again!',12,0,100,0,0,0,36910,'Crash Survivor - saved'),
(37067,0,2,'Time to run!',12,0,100,0,0,0,36911,'Crash Survivor - saved'),
(37067,0,3,'Let''s get out of this marsh!',12,0,100,0,0,0,36912,'Crash Survivor - saved');
