-- Gilneas 24592: Tempest's Reach Watchmen 37716 (faction 16, hostile to all) stand next to Genn, Godfrey and Lord Hewell
-- and fight them. Keep them hostile to the player only.
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|512 WHERE `entry`=37716; -- UNIT_FLAG_IMMUNE_TO_NPC
