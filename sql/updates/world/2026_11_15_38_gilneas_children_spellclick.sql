-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 14368 Save the Children!: the children kept npcflag 1 (gossip), so a right click opened an empty "Hello, <name>"
-- window instead of the spellclick that saves them (npc_gilneas_children adds the spellclick flag on reset, but
-- the client picks gossip first). Spellclick only, as in retail. James 36289 was also spawned twice 5 yd apart.
UPDATE `creature_template` SET `npcflag` = 16777216 WHERE `entry` IN (36287, 36288, 36289);
DELETE FROM `creature` WHERE `guid` = 149156 AND `id` = 36289;
DELETE FROM `creature_addon` WHERE `guid` = 149156;
