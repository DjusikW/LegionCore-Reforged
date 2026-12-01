-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilnean Crow 50260 (83 spawns, Gilneas only) sat on the ground with the flying animation: bytes1 0x03000001 =
-- stand state 1 (sit) + anim tier 3 (fly), and CanFly in creature_template_movement. Keep them sitting.
UPDATE `creature_template_addon` SET `bytes1` = 1 WHERE `entry` = 50260;
UPDATE `creature_template_movement` SET `Flight` = 0 WHERE `CreatureId` = 50260;
