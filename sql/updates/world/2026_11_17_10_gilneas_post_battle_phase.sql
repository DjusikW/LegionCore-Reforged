-- 24904: once the battle is won (complete or rewarded) the battle phase 262144 (aura 69485) ends and the
-- post-battle phase 524288 (aura 69486: Genn mourning Liam, Lorna for the turn-in and 24902) starts. Before, 69485
-- stayed on forever and the Forsaken at Greymane Court kept respawning after the credit, while 69486 only came
-- with 24903. spell_area quest_end_status lists the statuses that KEEP the aura: 9 = none|incomplete.
UPDATE `spell_area` SET `quest_end` = 24904, `quest_end_status` = 9 WHERE `spell` = 69485 AND `area` IN (4714, 4755) AND `quest_start` = 24676;
DELETE FROM `spell_area` WHERE `spell` = 69486 AND `area` IN (4714, 4755) AND `quest_start` = 24904;
INSERT INTO `spell_area` (`spell`, `area`, `quest_start`, `quest_end`, `aura_spell`, `racemask`, `classmask`, `active_event`, `gender`, `autocast`, `quest_start_status`, `quest_end_status`) VALUES
(69486, 4714, 24904, 0, 0, 0, 0, 0, 2, 1, 66, 0),
(69486, 4755, 24904, 0, 0, 0, 0, 0, 2, 1, 66, 0);
