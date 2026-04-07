event_inherited();

add_obj(0, 0, oPillar);
add_obj(32 * 3, 0, oPillar);
add_obj(32 * 6, 0, oPillar);
add_obj(32 * 9, 0, oPillar);

add_obj(0, 32 * 3, oPillar);
add_obj(32 * 9, 32 * 3, oPillar);

add_obj(0, 32 * 6, oPillar);
add_obj(32 * 3, 32 * 6, oPillar);
add_obj(32 * 6, 32 * 6, oPillar);
add_obj(32 * 9, 32 * 6, oPillar);

add_obj(32, 32 * 3, oChest);
add_obj(32 * 8, 32 * 3, oChest);

set_chest();
chest.add_loot(global.Items.batteries, .9);
chest.add_loot(global.Items.mega_batteries, .1);