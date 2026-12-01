-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- The rest of the Gilneas class trainers (other phases of map 654) also had the priest trainer menu 4466.
-- Same fix as 2026_11_15_36: each gets a menu of its own class.
UPDATE `creature_template` SET `gossip_menu_id` = 7263  WHERE `entry` = 35839;                -- warrior
UPDATE `creature_template` SET `gossip_menu_id` = 7262  WHERE `entry` IN (35874, 38467, 38798); -- hunter
UPDATE `creature_template` SET `gossip_menu_id` = 12050 WHERE `entry` IN (35871, 38796);        -- rogue
UPDATE `creature_template` SET `gossip_menu_id` = 7264  WHERE `entry` IN (35872, 38465, 38794); -- mage
UPDATE `creature_template` SET `gossip_menu_id` = 2383  WHERE `entry` IN (35869, 38797);        -- warlock
UPDATE `creature_template` SET `gossip_menu_id` = 3926  WHERE `entry` IN (35873, 36628);        -- druid
