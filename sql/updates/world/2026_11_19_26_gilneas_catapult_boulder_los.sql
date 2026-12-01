-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 24904 "The Battle for Gilneas City": the Damaged Catapult 38377 throws its boulder (72051, TRIGGER_MISSILE on a
-- trajectory) in an arc, but the cast was refused with "Target not in line of sight" whenever a wall stood on the
-- straight line to the aim point: from the catapult west of the jail (guid 148054, spawned as sniffed) Gorerot could
-- not be hit. The arc goes over the walls, so the straight-line check is skipped for this spell.
-- Revert: DELETE FROM `disables` WHERE `sourceType`=0 AND `entry`=72051;
DELETE FROM `disables` WHERE `sourceType`=0 AND `entry`=72051;
INSERT INTO `disables` (`sourceType`,`entry`,`flags`,`params_0`,`params_1`,`comment`) VALUES
(0,72051,64,'','','Damaged Catapult boulder - an arc, ignore LOS');
