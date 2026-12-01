-- Gilneas City: 14375 "Last Chance at Humanity" sends the player to Duskhaven by its reward spell 68639 (teleport,
-- spell_target_position). When the server stopped before the new position was saved, the player logged back in the
-- city (area 4755) with 14375 done: the city has nothing left for him and nothing brings him back (a softlock, seen
-- with a bot after a restart). Entering or logging in to 4755 with 14375 rewarded and 14313 "Among Humans Again" not
-- yet taken now casts the same teleport.
DELETE FROM `spell_area` WHERE `spell` = 68639 AND `area` = 4755;
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `classmask`, `active_event`, `gender`, `autocast`, `quest_start_status`, `quest_end_status`) VALUES
(68639, 4755, 14375, 14313, 0, 0, 0, 0, 2, 1, 64, 1);
