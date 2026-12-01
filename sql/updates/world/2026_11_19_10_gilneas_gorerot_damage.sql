-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 24904 "The Battle for Gilneas City": Gorerot 38331 killed level 10-13 players with one blow. 2026_11_17_06 moved
-- him from level 83 to 12 but kept the level 83 weapon damage (1007-1355), and Smash 71774 is weapon damage + 274.
-- Cata has him as a normal level 13 with DamageModifier 1: use the level 12 damage of the abominations next to him.
-- Revert: UPDATE creature_template SET mindmg=1007, maxdmg=1354.7 WHERE entry=38331;
UPDATE `creature_template` SET `mindmg`=32.3, `maxdmg`=41.8 WHERE `entry`=38331;
