-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas 14098 "Evacuate the Merchant Square": every house showed two doors (Merchant Square Door 195327).
-- 14 doors sit at the Cata 4.3.4 positions (13 in phaseMask 170, 46908 in 171); 12 more phase-1 copies
-- (46909-46920) stand on top of them. Before 14222 Gilneas City gives phase 1 (phase_definitions 4755/1)
-- and 59073 the 170 bits, so both copies were visible. Drop the copies and give the 14 doors phase 1 too,
-- so each door is seen once in every phase where one was seen before.
DELETE FROM `gameobject` WHERE `id`=195327 AND `guid` BETWEEN 46909 AND 46920 AND `phaseMask`=1;
UPDATE `gameobject` SET `phaseMask`=171 WHERE `id`=195327 AND `guid` IN (46908,46922,46923,46924,46925,46926,46927,46928,46929,46930,46931,46934,46935,47149);
