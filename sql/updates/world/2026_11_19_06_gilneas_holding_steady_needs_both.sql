-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 14366 "Holding Steady" opened after either 14347 "Hold the Line" or 14348 "You Can't Take 'Em Alone" (both point
-- NextQuestID at it). Wowhead puts both in one step before it: each-from-all exclusive group, both needed.
-- Revert: UPDATE `quest_template_addon` SET `ExclusiveGroup`=0 WHERE `ID` IN (14347,14348);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=-14347 WHERE `ID` IN (14347,14348);
