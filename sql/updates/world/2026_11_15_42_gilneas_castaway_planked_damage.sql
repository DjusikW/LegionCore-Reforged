-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Forsaken Castaway 36488 (level 6-7, quest 14412 "Washed Up", Hayward Fishery, Gilneas): its "Planked" 75395 is a
-- level-20 spell (SpellLevels base 20; effect 1 SCHOOL_DAMAGE 133-161, scaling never goes below the base level), so it
-- hit level 7-8 players for 103-138, a third of their health per cast.
-- Now the SmartAI casts it with a custom effect-1 base of 15 (15 + 1d29 = 16-44 damage), the 1 s stun unchanged.
-- Revert: UPDATE smart_scripts SET action_type=11, action_param1=75395, action_param2=0, action_param3=0, action_param4=0, action_param5=0 WHERE entryorguid=36488 AND source_type=0 AND id=0;
UPDATE smart_scripts SET action_type=210, action_param1=75395, action_param2=0, action_param3=0, action_param4=0, action_param5=15, action_param6=0
WHERE entryorguid=36488 AND source_type=0 AND id=0;
