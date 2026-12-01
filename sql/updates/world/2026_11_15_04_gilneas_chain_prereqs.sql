-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas storyline checked against the Wowhead chain (98 quests of 7.3.5) and the Cataclysm 4.3.4 world DB:
-- all quests present, givers and turn-ins spawned; five quests had no previous quest here and opened early
-- in a phase shared with the quest before them. PrevQuestID from the Cata DB.
INSERT INTO quest_template_addon (ID, PrevQuestID) VALUES
(14321,14320), -- Invasion after In Need of Ingredients
(14347,14336), -- Hold the Line after Kill or Be Killed
(14348,14336), -- You Can't Take 'Em Alone after Kill or Be Killed
(14368,14367), -- Save the Children! after The Allens' Storm Cellar
(14406,14399)  -- The Crowley Orchard after Grandma's Lost It Alright
ON DUPLICATE KEY UPDATE PrevQuestID=VALUES(PrevQuestID);
