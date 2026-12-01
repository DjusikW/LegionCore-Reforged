-- Gilneas 24904 "The Battle for Gilneas City": lines used by the battle script had BroadcastTextID 0, so ruRU clients saw English.
UPDATE `creature_text` SET `BroadcastTextID`=37888 WHERE `CreatureID`=38218 AND `GroupID`=20 AND `ID`=0;
UPDATE `creature_text` SET `BroadcastTextID`=38495 WHERE `CreatureID`=38218 AND `GroupID`=27 AND `ID`=0;
UPDATE `creature_text` SET `BroadcastTextID`=38345 WHERE `CreatureID`=38218 AND `GroupID`=30 AND `ID`=0;
UPDATE `creature_text` SET `BroadcastTextID`=38360 WHERE `CreatureID`=38218 AND `GroupID`=31 AND `ID`=0;
UPDATE `creature_text` SET `BroadcastTextID`=38366 WHERE `CreatureID`=38469 AND `GroupID`=0 AND `ID`=0;
UPDATE `creature_text` SET `BroadcastTextID`=38368 WHERE `CreatureID`=38469 AND `GroupID`=1 AND `ID`=0;
UPDATE `creature_text` SET `BroadcastTextID`=38364 WHERE `CreatureID`=38470 AND `GroupID`=0 AND `ID`=0;
