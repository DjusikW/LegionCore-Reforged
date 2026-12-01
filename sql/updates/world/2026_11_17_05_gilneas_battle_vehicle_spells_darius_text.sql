-- 24904: the vehicle bar is built from creature_template.spell1..8; the cannon and the catapult had their spells
-- only in creature_template_spell, so the player saw an empty bar.
UPDATE `creature_template` SET `spell1` = 72013 WHERE `entry` = 38424; -- Emberstone Cannon -> Emberstone Cannon (missile 72009)
UPDATE `creature_template` SET `spell1` = 72051 WHERE `entry` = 38377; -- Damaged Catapult -> Fiery Boulder (triggers 72050)
-- Darius Crowley 38415: battle lines had no BroadcastTextID, so they were always English. Groups 3/4 left as they are.
UPDATE `creature_text` SET `BroadcastTextID` = 38662 WHERE `CreatureID` = 38415 AND `GroupID` = 0 AND `ID` = 0;
UPDATE `creature_text` SET `BroadcastTextID` = 38361 WHERE `CreatureID` = 38415 AND `GroupID` = 1 AND `ID` = 0;
