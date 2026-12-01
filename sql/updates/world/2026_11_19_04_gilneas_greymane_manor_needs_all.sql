-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 14465 "To Greymane Manor" opened after any one of 14402 "Ready to Go", 14405 "Escape By Sea" and 14463
-- "Horses for Duskhaven" (all three point NextQuestID at it). Wowhead puts the three in one step before the manor and
-- all of them are needed: each-from-all exclusive group, the core then requires every quest of the group rewarded.
-- Revert: UPDATE `quest_template_addon` SET `ExclusiveGroup`=0 WHERE `ID` IN (14402,14405,14463);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=-14402 WHERE `ID` IN (14402,14405,14463);
