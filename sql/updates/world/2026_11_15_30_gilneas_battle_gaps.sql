-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 24904 The Battle for Gilneas City: gaps found against a retail run (8.1.2 video).
-- 1) The battle content of Gilneas City stood in phase 65536, which no spell_area aura grants, so nobody saw it:
--    Forsaken Crossbowman 38210, Vile Abomination 38420, Gorerot 38331, Damaged Catapult 38377 and 38348/38464.
--    They move to the battle phase 262144 (69485, from 24676), where the Forsaken Infantry 38192 already stands.
UPDATE `creature` SET `phaseMask` = 262144 WHERE `map` = 654 AND `phaseMask` = 65536 AND `id` IN (38210, 38348, 38377, 38331, 38420, 38464);

-- 2) Gorerot: script (Smash 71774, Thunderclap 8078); his yell in a new group, group 0 holds EN+DE sniffed rows.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_gorerot' WHERE `entry` = 38331;
DELETE FROM `creature_text` WHERE `CreatureID` = 38331 AND `GroupID` = 1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextID`,`comment`) VALUES
(38331, 1, 0, 'Gorerot crush puny worgen!!', 14, 0, 100, 0, 0, 0, 38251, 'Gorerot - Battle for Gilneas City');

-- 3) Prince Liam: battle shouts while the army fights at a checkpoint (BT 38494 / 38493).
DELETE FROM `creature_text` WHERE `CreatureID` = 38218 AND `GroupID` = 35;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextID`,`comment`) VALUES
(38218, 35, 0, 'Your time is up, Forsaken scum!', 12, 0, 100, 0, 0, 0, 38494, 'Prince Liam Greymane - Battle for Gilneas City'),
(38218, 35, 1, 'Gilneas will prevail!', 12, 0, 100, 0, 0, 0, 38493, 'Prince Liam Greymane - Battle for Gilneas City');
