-- 24902 "The Hunt For Sylvanas": Tobias Mistmantle 38507 moves to the C++ script npc_tobias_mistmantle_hunt (same route,
-- waits for the player, slower leaps). His smart_scripts rows stay in the table but are no longer used.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_tobias_mistmantle_hunt' WHERE `entry` = 38507;
