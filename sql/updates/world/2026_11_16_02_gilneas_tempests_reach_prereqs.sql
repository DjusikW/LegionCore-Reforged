-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas, Tempest's Reach / Stormglen: 24677 "Flank the Forsaken" (King Genn Greymane 37876), 24674 "Slaves to No One"
-- (Marcus 37803) and 24675 "Last Meal" (Magda Whitewall 38143) had no previous quest. Their givers stand in the
-- post-earthquake phase 16384 from 14386 on, so the "!" showed on the map during Preparations / Too Close / Take Back
-- What's Ours, and Genn offered 24677 while 24592 "Betrayal at Tempest's Reach" (save him) was still in progress.
-- Wowhead storyline order: 24672 Onwards and Upwards -> 24592 Betrayal -> 24677 Flank -> 24575 Liberation Day
-- -> 24674 Slaves to No One / 24675 Last Meal (Stormglen, Lorna Crowley's camp, reached by 24677).
-- Revert: UPDATE quest_template_addon SET PrevQuestID=0 WHERE ID IN (24677,24674,24675);
UPDATE quest_template_addon SET PrevQuestID=24592 WHERE ID=24677;
UPDATE quest_template_addon SET PrevQuestID=24677 WHERE ID IN (24674,24675);
