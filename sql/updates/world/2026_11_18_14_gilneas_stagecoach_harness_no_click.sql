-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- 24438 "Exodus": clicking the Stagecoach Harness (38755 static, 43336 summoned) ran 46598 Ride Vehicle Hardcoded and
-- seated the player in the harness' free carriage seat 2 between the horses (the static harness lost its carriage
-- accessory in 2026_11_15_43). 72767 on 38755 summoned a ride for anyone, without the quest. The ride starts from the
-- carriage 44928 gossip (npc_stagecoach_carriage_exodus), so the harnesses are not clickable.
-- Revert: INSERT INTO npc_spellclick_spells VALUES (38755,46598,1,0,1),(38755,72767,1,0,1),(43336,46598,1,0,1);
DELETE FROM `npc_spellclick_spells` WHERE `npc_entry` IN (38755,43336) AND `spell_id` IN (46598,72767);
