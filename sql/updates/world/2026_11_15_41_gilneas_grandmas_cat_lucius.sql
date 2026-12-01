-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 14401 "Grandma's Cat" (Gilneas): clicking Chance the Cat 36459 summons Lucius the Cruel 36461, who drops the
-- quest item Chance 49281.
-- Broken by 2026_11_15_39 (npcflag 1 removed, spellclick only): the SmartAI summoned Lucius on GOSSIP_HELLO, which no
-- longer fires, so nothing happened on click. Now it reacts to the spellclick spell 68743 hitting the cat, once per 60 s
-- (the summon lives 60 s).
-- Revert: UPDATE smart_scripts SET event_type=64, event_param1=0, event_param3=0, event_param4=0 WHERE entryorguid=36459 AND source_type=0 AND id=0;
UPDATE smart_scripts SET event_type=8, event_param1=68743, event_param2=0, event_param3=60000, event_param4=60000
WHERE entryorguid=36459 AND source_type=0 AND id=0;
