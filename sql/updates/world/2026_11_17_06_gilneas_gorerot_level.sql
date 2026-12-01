-- 24904: Gorerot 38331 was level 83 (HpMulti 190 -> millions of HP); catapult boulders and level 10-13 players
-- missed/resisted and could not bring him down before Liam's 3 min cap. Same level as the other abominations.
UPDATE `creature_template` SET `minlevel` = 12, `maxlevel` = 12 WHERE `entry` = 38331;
