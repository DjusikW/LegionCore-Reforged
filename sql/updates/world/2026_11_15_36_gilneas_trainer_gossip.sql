-- Portions Copyright (C) 2026 DjusikW <https://github.com/DjusikW>
-- Gilneas trainers all had the priest trainer menu 4466 ("I seek more training in the priestly ways."), including
-- Jack "All-Trades" Derrington, the profession trainer. Give each the menu of its own class (menus used by the same
-- class trainers elsewhere); the priest trainer 44468 keeps 4466.
UPDATE `creature_template` SET `gossip_menu_id` = 7262  WHERE `entry` = 44461;          -- hunter
UPDATE `creature_template` SET `gossip_menu_id` = 12050 WHERE `entry` = 44464;          -- rogue
UPDATE `creature_template` SET `gossip_menu_id` = 7264  WHERE `entry` IN (36631, 44465); -- mage
UPDATE `creature_template` SET `gossip_menu_id` = 2383  WHERE `entry` IN (36652, 44469); -- warlock
UPDATE `creature_template` SET `gossip_menu_id` = 7690  WHERE `entry` = 50247;          -- Jack "All-Trades" Derrington, professions
