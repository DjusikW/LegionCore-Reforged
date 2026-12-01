-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 24438 "Exodus": the summoned Stagecoach Harness 43336 ran off alone - no horses, no carriage - and the player stayed
-- behind. ObjectMgr::LoadVehicleTemplateAccessories skips every accessory of a vehicle that has no npc_spellclick_spells
-- row, and the rows of 38755/43336 (2026_11_18_14) and 44928 (2026_11_15_15) were deleted to stop the click from
-- seating the player. So the harnesses lost their horses 43338 and the carriage 44928, and the carriage lost its driver
-- 38853, Lorna 51409 and passengers.
-- Now the rows are back without the spellclick npc flag (add_npc_flag 0: the carriage keeps its gossip) and with a
-- condition "clicker is not a player": Vehicle::InstallAccessory boards the accessories through this same spellclick,
-- so they still take their seats, while a player's click does nothing (the script seats the player via EnterVehicle).
-- Revert:
--   DELETE FROM npc_spellclick_spells WHERE npc_entry IN (38755,43336,44928) AND spell_id=46598;
--   DELETE FROM conditions WHERE SourceTypeOrReferenceId=18 AND SourceGroup IN (38755,43336,44928) AND SourceEntry=46598;
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` IN (38755,43336,44928);
INSERT INTO `npc_spellclick_spells` (`npc_entry`,`spell_id`,`cast_flags`,`user_type`,`add_npc_flag`) VALUES
(38755,46598,1,0,0),
(43336,46598,1,0,0),
(44928,46598,1,0,0);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=18 AND `SourceGroup` IN (38755,43336,44928) AND `SourceEntry`=46598;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(18,38755,46598,0,0,32,0,16,0,0,1,0,'','Stagecoach Harness - spellclick seats the accessories, not players'),
(18,43336,46598,0,0,32,0,16,0,0,1,0,'','Stagecoach Harness (Exodus) - spellclick seats the accessories, not players'),
(18,44928,46598,0,0,32,0,16,0,0,1,0,'','Stagecoach Carriage - spellclick seats the accessories, not players');
