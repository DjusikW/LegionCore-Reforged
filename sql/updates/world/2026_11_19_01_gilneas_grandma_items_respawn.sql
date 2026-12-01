-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 14399 "Grandma's Lost It Alright" / 14400 "I Can't Wear This": Linen-Wrapped Book 196473 and Grandma's Good Clothes
-- 196472 have one spawn each and a 5 minute respawn, so players on the quest wait for each other. 30 s like the
-- 14404 ship repair parts (2026_11_16_05).
-- Revert: UPDATE `gameobject` SET `spawntimesecs`=300 WHERE `guid` IN (47007,47162);
UPDATE `gameobject` SET `spawntimesecs`=30 WHERE `guid` IN (47007,47162) AND `id` IN (196473,196472);
