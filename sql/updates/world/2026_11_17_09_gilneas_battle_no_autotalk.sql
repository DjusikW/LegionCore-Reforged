-- 24904: Genn 38470, Darius 38415 and Lorna 38426 get a plain script; the default AI looped their sniffed timed
-- lines (e.g. Genn "LIAM!! NO!!!", Darius "He's too strong!" in EN/DE) in every fight. Liam's script makes them talk.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_gilneas_battle_no_autotalk' WHERE `entry` IN (38470, 38415, 38426);
