-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 26706 "Endgame": the gunship rope 204428 (goober, script go_gilneas_gunship_rope) kept the sniffed flag 16
-- GO_FLAG_NOT_SELECTABLE, so the client did not let the player click it and nobody could get down to the main deck.
-- Revert: UPDATE gameobject_template SET flags=flags|16 WHERE entry=204428;
UPDATE `gameobject_template` SET `flags`=`flags`&~16 WHERE `entry`=204428;
