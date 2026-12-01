-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas City phases (zone 4755), as the Cataclysm 4.3.4 spell_area: phase 2 (59073) ends when The Rebel Lord's
-- Arsenal (14159) is rewarded; phase 4 (72870) from 14159 to Save Krennan Aranas (14293); phase 8 (72872) from 14293
-- to Never Surrender, Sometimes Retreat (14221); phase 1024 (76642) from 14221 to Last Stand (14222).
-- The C++ quest scripts switch these auras on the spot; without spell_area rows phase 2 came back on every area
-- change (phases 2 and 4 together) and phases 4/8 were lost on relog.
-- quest_end_status is the set of allowed statuses of the end quest: 11 = none | complete | incomplete (not rewarded).
UPDATE spell_area SET quest_end=14159, quest_end_status=11 WHERE spell=59073 AND area=4755 AND quest_start=14091;
DELETE FROM spell_area WHERE area=4755 AND spell IN (72870,72872,76642);
INSERT INTO spell_area (spell,area,quest_start,quest_end,aura_spell,racemask,classmask,active_event,gender,autocast,quest_start_status,quest_end_status) VALUES
(72870,4755,14159,14293,0,0,0,0,2,1,64,11),
(72872,4755,14293,14221,0,0,0,0,2,1,64,11),
(76642,4755,14221,14222,0,0,0,0,2,1,64,11);
