-- 24904: Liam 38218 outran the players. Unit::UpdateSpeed re-applies the template speed_run (1.38571) on every
-- aura/combat change, so the script's SetSpeed(1.0) only held until the first buff. Player pace in the template.
UPDATE `creature_template` SET `speed_run` = 1 WHERE `entry` = 38218;
