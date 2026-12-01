-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas City, Merchant Square: Prince Liam Greymane (34850) and the City Guards (34864) wear invisibility
-- type 30 (aura 89319); the player sees them through spell 100044 granted by spell_area. quest_end_status
-- is the set of allowed statuses of the end quest, and 66 (complete|rewarded) kept a fresh worgen without
-- the aura, so the quest giver of Lockdown! (14078) was missing. Keep it while Something's Amiss (14091)
-- is not taken; taking it moves the player to phase 2 (spell 59073).
UPDATE spell_area SET quest_end_status=1 WHERE spell=100044 AND area=4756 AND quest_start=14078 AND quest_end=14091;
