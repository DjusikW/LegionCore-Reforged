-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Duskhaven phase 4096 (spell 68481) was only cast once by King Genn Greymane 36332 when 14375 Last Chance at
-- Humanity is turned in (npc_king_genn_greymane_c2). The aura does not survive a relog or server restart, and the
-- only spell_area row (area -654, autocast 0) never applies it, so after a relog Duskhaven lost its 4096 NPCs and
-- objects, e.g. the Crate of Mandrake Essence 196394 that ends 14320 In Need of Ingredients.
-- Keep it in Gilneas (zone 4714) from 14375 rewarded until 14321 Invasion is rewarded (phase 8192 takes over).
DELETE FROM `spell_area` WHERE `spell` = 68481 AND `area` = 4714;
INSERT INTO `spell_area` (`spell`,`area`,`quest_start`,`quest_end`,`aura_spell`,`racemask`,`classmask`,`active_event`,`gender`,`autocast`,`quest_start_status`,`quest_end_status`) VALUES
(68481, 4714, 14375, 14321, 0, 0, 0, 0, 2, 1, 64, 11);
