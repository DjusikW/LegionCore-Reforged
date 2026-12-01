-- 14434 "Rut'theran Village" (last Gilneas quest) had no previous quest and showed up during the city battle.
-- It follows 26706 "Endgame".
UPDATE `quest_template_addon` SET `PrevQuestID` = 26706 WHERE `ID` = 14434;
