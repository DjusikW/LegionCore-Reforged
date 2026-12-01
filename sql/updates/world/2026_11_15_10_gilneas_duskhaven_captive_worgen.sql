-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Duskhaven: the Captive Worgen (36698) stood next to the stocks instead of being locked in them; the Cata 4.3.4
-- template addon carries the stocks aura 69196.
DELETE FROM creature_template_addon WHERE entry=36698;
INSERT INTO creature_template_addon (entry,path_id,mount,bytes1,bytes2,emote,auras) VALUES (36698,0,0,0,1,0,'69196');
