-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Quest 14368 "Save the Children!" (Duskhaven, Gilneas).
-- Broken: Cynthia 36287, Ashley 36288 and James 36289 had SmartAI rows on the gossip event (64) but an empty
-- AIName, while the quest runs through spellclick 68596-68598 (DUMMY + SCRIPT_EFFECT), so clicking a child did
-- nothing and the quest could not be done.
-- Now: C++ npc_gilneas_children (ported from LoA-Pandaria-Playerbots): the spell hit gives the credit, the
-- player says the line, the child answers and runs to the Allens' basement, then despawns.
-- Revert: UPDATE creature_template SET ScriptName='' WHERE entry IN (36287,36288,36289);
DELETE FROM smart_scripts WHERE entryorguid IN (36287,36288,36289) AND source_type=0;
UPDATE creature_template SET AIName='', ScriptName='npc_gilneas_children' WHERE entry IN (36287,36288,36289);
