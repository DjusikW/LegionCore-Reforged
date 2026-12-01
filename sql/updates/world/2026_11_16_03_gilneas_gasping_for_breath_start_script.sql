-- Gilneas 14395 "Gasping for Breath": quest_start_scripts gave one 36450 credit and marked the quest explored
-- on accept, so it completed at 1/4. Credit now only comes from carrying a watchman ashore (npc_drowning_watchman).
DELETE FROM `quest_start_scripts` WHERE `id`=14395;
UPDATE `quest_template_addon` SET `SpecialFlags`=`SpecialFlags`&~2 WHERE `ID`=14395;
