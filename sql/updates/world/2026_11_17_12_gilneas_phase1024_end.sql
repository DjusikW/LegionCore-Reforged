-- Gilneas: aura 67789 (phase 1024) started at 14222 and never ended, so the fight in the Cathedral of Dawn
-- (Frenzied Stalker 35627 vs Northgate Rebel 41015) was still there during 24902 "The Hunt For Sylvanas". Phase 1024
-- only holds that fight and Genn/Godfrey/Krennan for 14375 "Last Chance at Humanity" (they start and end it), so it
-- ends once 14375 is rewarded. quest_end_status lists the statuses that KEEP the aura: 11 = none|complete|incomplete.
UPDATE `spell_area` SET `quest_end` = 14375, `quest_end_status` = 11 WHERE `spell` = 67789 AND `area` IN (4714, 4755) AND `quest_start` = 14222;
