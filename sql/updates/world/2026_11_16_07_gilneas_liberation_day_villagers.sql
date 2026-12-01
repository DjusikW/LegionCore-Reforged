-- Gilneas 24575 "Liberation Day": opening the Slave Shackles 201775 gave credit but the Enslaved Villager 37694 stayed put,
-- and 4 shackles had no villager at all. Opening the shackles now tells the villager next to it to thank the player and leave.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37694;
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=201775;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (37694,201775) AND `source_type` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(201775,1,0,0,70,0,100,0,0,0,0,0,45,1,1,0,0,0,0,19,37694,4,0,0,0,0,0,'Slave Shackles - On opened - Set data 1 1 on closest Enslaved Villager'),
(37694,0,0,1,38,0,100,0,1,1,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Enslaved Villager - On data 1 1 - Say line 0'),
(37694,0,1,0,61,0,100,0,0,0,0,0,41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Enslaved Villager - Linked - Despawn in 3 s');
-- new talk group 0 (group 3 holds mixed sniffed rows and stays untouched)
DELETE FROM `creature_text` WHERE `CreatureID`=37694 AND `GroupID`=0;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextID`,`comment`) VALUES
(37694,0,0,'It''s true then?  Even those afflicted by the Curse are fighting the Forsaken!',12,0,100,0,0,0,37238,'Enslaved Villager - freed'),
(37694,0,1,'The Forsaken will pay for what they''ve done!',12,0,100,0,0,0,37239,'Enslaved Villager - freed');
-- shackles without a villager
DELETE FROM `gameobject` WHERE `guid` IN (47108,47110,47116,47119) AND `id`=201775;
