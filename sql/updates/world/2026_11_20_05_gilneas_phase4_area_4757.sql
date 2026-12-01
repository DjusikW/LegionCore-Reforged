-- Gilneas City: the phase auras of the stage after 14159 (72870, 72872, 76642; phase 4) were cast only in area 4755,
-- not in 4757 where e.g. Lord Darius Crowley 35378 takes 14204 "From the Shadows": the player lost the phase there and
-- could not turn the quest in (seen with a bot). The Cataclysm 4.3.4 DB has all three in 4757 too; same quest windows
-- as our 4755 rows. (Same kind of gap as 59073, 2026_11_20_02.)
DELETE FROM `spell_area` WHERE `spell` IN (72870, 72872, 76642) AND `area` = 4757;
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `classmask`, `active_event`, `gender`, `autocast`, `quest_start_status`, `quest_end_status`) VALUES
(72870, 4757, 14159, 14293, 0, 0, 0, 0, 2, 1, 64, 11),
(72872, 4757, 14293, 14221, 0, 0, 0, 0, 2, 1, 64, 11),
(76642, 4757, 14221, 14222, 0, 0, 0, 0, 2, 1, 64, 11);
