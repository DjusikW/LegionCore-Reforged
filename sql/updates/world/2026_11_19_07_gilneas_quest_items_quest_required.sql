-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 14400 "I Can't Wear This" (Grandma's Good Clothes 196472 -> 49279) and 14404 "Not Quite Shipshape" (crates 196810,
-- 196809, 196808 -> 49337, 49338, 49339): the loot rows had QuestRequired 0, so the item dropped for anyone and a
-- quest-only looter (our bots) did not see it as quest loot. Marked quest loot like the book 196473 -> 49280 of 14399.
-- Revert: UPDATE `gameobject_loot_template` SET `QuestRequired`=0 WHERE `Entry` IN (196472,196808,196809,196810);
UPDATE `gameobject_loot_template` SET `QuestRequired`=1 WHERE (`Entry`,`Item`) IN ((196472,49279),(196810,49337),(196809,49338),(196808,49339));
