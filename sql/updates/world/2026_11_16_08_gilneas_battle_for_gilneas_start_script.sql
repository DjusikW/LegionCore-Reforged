-- Gilneas 24904 "The Battle for Gilneas City": quest_start_scripts held 140 duplicated rows (teleport to -1665,1614 + QUEST_EXPLORED).
-- Accepting the quest teleported the player ~70 times in one tick (endless loading screen) and completed it at once.
-- The battle is scripted in gilneas.cpp (Krennan Aranas 38553 / Prince Liam 38218) and gives credit 38854.
DELETE FROM `quest_start_scripts` WHERE `id`=24904;
UPDATE `quest_template_addon` SET `SpecialFlags`=`SpecialFlags`&~2 WHERE `ID`=24904;
