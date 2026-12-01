-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Chance the Cat 36459 (quest 14401 "Grandma's Cat", given by Grandma Wahl 36458 after the earthquake) was spawned
-- only in the Duskhaven battle phase 8192. Since 2026_11_15_43 ends that phase when 14386 is rewarded, the cat would
-- vanish before the quest is available. Move it to the post-earthquake phase 16384 (68483), where Grandma Wahl is.
-- Revert: UPDATE creature SET phaseMask=8192 WHERE guid=149276 AND id=36459;
UPDATE creature SET phaseMask=16384 WHERE guid=149276 AND id=36459;
