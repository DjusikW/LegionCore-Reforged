-- Gilneas 24904: Rapier of the Gilnean Patriots 50334 (on use 71388) said "wrong zone". Its only spell_area row allowed
-- Livery Outpost (4842) after 24904 was REWARDED, i.e. never during the battle. Allow it in Gilneas City and the
-- Gilneas zone while 24904 is incomplete or complete.
DELETE FROM `spell_area` WHERE `spell`=71388;
INSERT INTO `spell_area` (`spell`,`area`,`quest_start`,`quest_end`,`aura_spell`,`racemask`,`classmask`,`active_event`,`gender`,`autocast`,`quest_start_status`,`quest_end_status`) VALUES
(71388,4755,24904,0,0,0,0,0,2,0,10,0),
(71388,4714,24904,0,0,0,0,0,2,0,10,0);
