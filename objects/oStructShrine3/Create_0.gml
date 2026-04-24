event_inherited();

add_obj(32 * 3, 0, oPillar);
add_obj(32 * 5, 0, oPillar);
add_obj(32 * 2, 32 * 2, oPillar);
add_obj(32 * 6, 32 * 2, oPillar);
add_obj(0, 32 * 3, oPillar);
add_obj(32 * 8, 32 * 3, oPillar);
add_obj(32 * 4, 32 * 4, oChest);
add_obj(0, 32 * 5, oPillar);
add_obj(32 * 8, 32 * 5, oPillar);
add_obj(32 * 2, 32 * 6, oPillar);
add_obj(32 * 6, 32 * 6, oPillar);
add_obj(32 * 3, 32 * 8, oPillar);
add_obj(32 * 5, 32 * 8, oPillar);

set_chest();
chest.add_loot(global.Items.batteries, .6);
chest.add_loot(global.Items.buff_juice, .2);
chest.add_loot(global.Items.bread_crumbs, .2);