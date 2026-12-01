-- 14434 "Rut'theran Village": the player stayed in Gilneas after the turn-in. Admiral Nightwind 36616 teleports him to
-- Rut'theran in C++ (npc_admiral_nightwind_gilneas, only on map 654); the end script keeps only the aura removal (its
-- teleport row was there 139 times). Reward spell 78107 binds the hearthstone and had no target position
-- ("Spell::EffectBind - unknown teleport coordinates for spell ID 78107"): Rut'theran Village.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_admiral_nightwind_gilneas' WHERE `entry` = 36616;
DELETE FROM `quest_end_scripts` WHERE `id` = 14434 AND `command` = 6;
DELETE FROM `spell_target_position` WHERE `id` = 78107;
INSERT INTO `spell_target_position` (`id`, `target_map`, `target_position_x`, `target_position_y`, `target_position_z`, `target_orientation`) VALUES
(78107, 1, 8287.74, 983.735, 12.8264, 6.14469);
