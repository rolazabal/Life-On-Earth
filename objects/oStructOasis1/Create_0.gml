// Inherit the parent event
event_inherited();

add_obj(0, 0, oOasis1);
add_obj(4 * 32, 2 * 32, oChest);

set_chest();

chest.add_loot(global.Items.invisibility_juice, .13);
chest.add_loot(global.Items.attract_juice, .13);
chest.add_loot(global.Items.bread_crumbs, .13);
chest.add_loot(global.Items.mega_batteries, .61);
