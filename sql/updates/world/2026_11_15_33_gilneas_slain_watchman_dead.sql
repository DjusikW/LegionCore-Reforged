-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Slain Watchman 36205 (Duskhaven, gives 14321 Invasion) stood upright with his sword; in retail he lies dead
-- on the ground and players take the quest from his body. Stand state 7 = dead.
DELETE FROM `creature_template_addon` WHERE `entry` = 36205;
INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES
(36205, 0, 0, 7, 1, 0, '');
