-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 14348 You Can't Take 'Em Alone: the Horrid Abomination 36231 got the credit from SmartAI the moment the keg hit
-- and then kept walking with the keg on its head - no explosion. Now npc_gilneas_horrid_abomination: it stops,
-- explodes after 3 s (68560), gives the credit and despawns.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_gilneas_horrid_abomination' WHERE `entry` = 36231;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 36231 AND `source_type` = 0;
