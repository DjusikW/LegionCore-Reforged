-- Gilneas City: phase 2 (aura 59073, quests 14091..14159) was cast only in area 4755. The class trainers of the
-- 14099 follow-ups stand in areas 4714 (warlock 35869, rogue 35871, hunter 35874) and 4757 (warrior, priest, mage,
-- shaman): a player walking there lost the phase and could not turn in e.g. 14273 "Twisted Sister". The Cataclysm 4.3.4
-- world DB (TDB 434.22011) has 59073 in 4714 and 4757 too; same quest window as our 4755 row.
DELETE FROM `spell_area` WHERE `spell` = 59073 AND `area` IN (4714, 4757);
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `classmask`, `active_event`, `gender`, `autocast`, `quest_start_status`, `quest_end_status`) VALUES
(59073, 4714, 14091, 14159, 0, 0, 0, 0, 2, 1, 74, 11),
(59073, 4757, 14091, 14159, 0, 0, 0, 0, 2, 1, 74, 11);
