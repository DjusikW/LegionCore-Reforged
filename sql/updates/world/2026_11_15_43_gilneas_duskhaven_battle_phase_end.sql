-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas, Duskhaven battle phase 8192 (spell 68482, quests 14321-14386): every spell_area row had quest_end 0, so the
-- phase was never removed. After 14386 "Leader of the Pack" the earthquake terrain swap (phase_definitions 4714/1,
-- condition: 14386 rewarded) floods the coast, but the battle spawns (Forsaken Footsoldier 36236, Forsaken Catapult
-- 36283, Forsaken Sailor 36396, invaders, abominations...) stayed visible, standing in the sea and hanging in the air.
-- 14396 "As the Land Shatters" ends with "The ocean... swallowed everything... the Forsaken... our men!".
-- Now the phase ends when 14386 is rewarded (quest_end_status 11 = none/complete/incomplete), the same switch as the
-- terrain swap and the post-earthquake phase 16384 (68483). Chance the Cat is moved to 16384 by the next update.
-- Revert: UPDATE spell_area SET quest_end=0 WHERE spell=68482;
UPDATE spell_area SET quest_end=14386, quest_end_status=11 WHERE spell=68482;
