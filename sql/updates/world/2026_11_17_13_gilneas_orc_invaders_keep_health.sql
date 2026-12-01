-- 24681 "They Have Allies, But So Do We": Orc Raider 37916, Orcish War Machine 37921, Wolfmaw Outrider 37938 evaded
-- out of the Glaive Thrower's reach and healed to full after every shot. The script keeps their health on evade and
-- turns off their regeneration. RegenHealth stays 1: with 0 the core spawns them at creature.curhealth (12).
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_gilneas_orc_invader', `RegenHealth` = 1 WHERE `entry` IN (37916, 37921, 37938);
