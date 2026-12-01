-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Greymane Manor stagecoach (quest 24438 "Exodus", Gilneas): two carriages stood one inside the other. The static
-- harness 38755 (guid 148584) carries a Stagecoach Carriage 44928 accessory in seat 2, and the static carriage spawn
-- 148523 (the one the Exodus gossip uses) stands on the same spot, so both showed, each with its own passengers.
-- Now the static harness keeps only its horses; the ride itself uses the summoned harness 43336, whose seat-2 carriage
-- is unchanged.
-- Revert:
--   INSERT INTO vehicle_template_accessory (EntryOrAura,accessory_entry,seat_id,offsetX,offsetY,offsetZ,offsetO,minion,description,summontype,summontimer)
--     VALUES (38755,44928,2,0,0,-0.0139,0,1,'38755 - 44928',8,0);
DELETE FROM vehicle_template_accessory WHERE EntryOrAura=38755 AND seat_id=2 AND accessory_entry=44928;
