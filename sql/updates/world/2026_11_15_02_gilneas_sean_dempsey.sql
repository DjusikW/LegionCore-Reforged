-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- By the Skin of His Teeth (14154): the wounded Sean Dempsey (35081) lies on the prison roof while the player
-- holds the worgen back. He was a normal target, so the worgen attacked him and he stood up to fight.
-- Immune to players and creatures (256 | 512): nobody engages him, he keeps lying (creature_template_addon bytes1 7).
UPDATE creature_template SET unit_flags=unit_flags|768 WHERE entry=35081;
