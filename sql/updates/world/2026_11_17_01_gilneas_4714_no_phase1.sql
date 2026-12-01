-- Gilneas (zone 4714) phase_definitions entry 1 (terrain swap 655 after 14386) also added phase 1. From Livery Outpost
-- players saw the start-area Panicked Citizens of Gilneas City (phase 1, zone 4755) during 24904. Terrain swap only.
-- Phase-1-only spawns in 4714 are two Spirit Healers, covered by the 65535 ones.
UPDATE `phase_definitions` SET `phasemask`=0 WHERE `zoneId`=4714 AND `entry`=1;
