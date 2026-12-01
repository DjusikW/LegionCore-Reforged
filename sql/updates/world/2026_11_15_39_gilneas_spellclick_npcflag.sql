-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Same bug as the children of 14368 (2026_11_15_38): these Gilneas spellclick NPCs kept npcflag 1 (gossip) with no
-- gossip menu, so a right click opened an empty "Hello, <name>" window instead of the spellclick.
--   36440 Drowning Watchman (14395 Gasping for Breath, spellclick 68735)
--   36459 (spellclick 68743, Duskhaven phase 8192)
--   43747 Hippogryph (26706 Endgame, spellclick 81877)
UPDATE `creature_template` SET `npcflag` = 16777216 WHERE `entry` IN (36440, 36459, 43747) AND `npcflag` = 1;
