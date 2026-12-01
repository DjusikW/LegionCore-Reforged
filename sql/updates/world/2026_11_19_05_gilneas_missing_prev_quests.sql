-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas quests without a previous quest whose giver stands in the same phase earlier in the storyline, so they could
-- be taken out of order (Wowhead storyline order; the giver is the turn-in NPC of the previous quest):
--   14398 Grandma Wahl, 14403 The Hayward Brothers  <- 14397 Evacuation (Gwen Armstead 36452)
--   14404 Not Quite Shipshape, 14412 Washed Up      <- 14403 The Hayward Brothers (Sebastian Hayward 36456)
--   24495 Pieces of the Past, 24578 The Blackwald   <- 24501 Queen-Sized Troubles (37815 stands next to 37102 in Stormglen)
--   24628 Preparations, 24646 Take Back What's Ours <- 24627 At Our Doorstep (Tal'doren, 37873 next to 37195)
-- Revert: UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID` IN (14398,14403,14404,14412,24495,24578,24628,24646);
UPDATE `quest_template_addon` SET `PrevQuestID`=14397 WHERE `ID` IN (14398,14403) AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `PrevQuestID`=14403 WHERE `ID` IN (14404,14412) AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `PrevQuestID`=24501 WHERE `ID` IN (24495,24578) AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `PrevQuestID`=24627 WHERE `ID` IN (24628,24646) AND `PrevQuestID`=0;
