-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 26706 "Endgame": the 7.3.5 client crashed (ERROR #132, null read) while flying the hippogryph towards the static
-- Horde gunship. GO 800100 used display 8253 (the transport WMO, FileDataID 115250) as a generic type 5 object; WMO
-- models are shown through type 14 MAP_OBJECT (the 393 building templates already use it). Revert: type=5.
UPDATE `gameobject_template` SET `type`=14 WHERE `entry`=800100 AND `type`=5;
