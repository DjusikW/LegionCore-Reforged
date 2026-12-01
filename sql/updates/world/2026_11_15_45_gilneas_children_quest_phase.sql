-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 14368 "Save the Children!" (Duskhaven, Gilneas): Cynthia 36287, Ashley 36288 and James 36289 stood in the
-- shared battle phase 8192, so a player who had already saved them and turned the quest in still saw them waiting.
-- They now get their own phase 2048 (spell 68480, an unused Gilneas phase aura from the 68480-68483 set; no other
-- spawn in zone 4714 uses 2048). The phase is on while 14368 is in the quest log (incomplete or complete,
-- quest_start_status 10) and ends when 14368 is rewarded; quest_end 14386 also drops it after the earthquake for a
-- player who never turned 14368 in. Trade-off: a player who has not taken 14368 does not see the children.
-- Revert: DELETE FROM spell_area WHERE spell=68480 AND area=4714; UPDATE creature SET phaseMask=8192 WHERE guid IN (149182,149149,148958);
DELETE FROM spell_area WHERE spell=68480 AND area=4714;
INSERT INTO spell_area (spell, area, quest_start, quest_end, aura_spell, racemask, classmask, active_event, gender, autocast, quest_start_status, quest_end_status) VALUES
(68480, 4714, 14368, 14386, 0, 0, 0, 0, 2, 1, 10, 11);
UPDATE creature SET phaseMask=2048 WHERE guid IN (149182,149149,148958) AND id IN (36287,36288,36289);
