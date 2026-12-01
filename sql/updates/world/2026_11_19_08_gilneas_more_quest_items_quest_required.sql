-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- More Gilneas quest objective items whose loot rows had QuestRequired 0 (see 2026_11_19_07): they dropped for anyone
-- and a quest-only looter did not see them as quest loot.
-- 14401 Grandma's Cat: npc 36461 -> 49281; 24628 Preparations: npc 37757 -> 50017; 24602 Laid to Rest: npc 37884 and
-- object 201871 -> 49921; 24646 Take Back What's Ours: object 201939 -> 50086.
-- Revert: set QuestRequired back to 0 for the same (Entry, Item) pairs.
UPDATE `creature_loot_template` SET `QuestRequired`=1 WHERE (`Entry`,`Item`) IN ((36461,49281),(37757,50017),(37884,49921));
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE (`Entry`,`Item`) IN ((201871,49921),(201939,50086));
