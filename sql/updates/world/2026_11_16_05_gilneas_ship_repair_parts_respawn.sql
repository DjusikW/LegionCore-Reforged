-- Gilneas 14404 "Not Quite Shipshape": each of the three parts has a single spawn with a 5 min respawn, so a group waits 5 min.
UPDATE `gameobject` SET `spawntimesecs`=30 WHERE `id` IN (196808,196809,196810);
