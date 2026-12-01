-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 24472 "Introductions Are in Order" (Koroth's Den, Gilneas): looting Koroth's Banner 201594 should bring
-- Koroth the Hillbreaker 36294 out of his den, yelling at the thief. The quest worked, but Koroth had no AI and
-- the scene never played.
-- Now: C++ npc_koroth_the_hillbreaker / go_koroth_banner (ported from LoA-Pandaria-Playerbots, SQL 2026_10_04_34).
-- His yells (BT 36914/36913) were only in groups 3/4 here; groups 0/1 are added, the old groups are left alone.
-- Revert:
--   UPDATE creature_template SET ScriptName='' WHERE entry=36294;
--   UPDATE gameobject_template SET ScriptName='' WHERE entry=201594;
--   DELETE FROM creature_text WHERE CreatureID=36294 AND GroupID IN (0,1);
UPDATE creature_template SET AIName='', ScriptName='npc_koroth_the_hillbreaker' WHERE entry=36294;
UPDATE gameobject_template SET AIName='', ScriptName='go_koroth_banner' WHERE entry=201594;

DELETE FROM creature_text WHERE CreatureID=36294 AND GroupID IN (0,1);
INSERT INTO creature_text (CreatureID,GroupID,ID,Text,Type,Language,Probability,Emote,Duration,Sound,BroadcastTextID,comment) VALUES
(36294,0,0,'Who dares to touch Koroth''s banner!?',14,0,100,0,0,0,36914,'Koroth the Hillbreaker - banner taken'),
(36294,1,0,'You puny thief!  Koroth find you!  Koroth smash your face in!',14,0,100,0,0,0,36913,'Koroth the Hillbreaker - banner taken');
