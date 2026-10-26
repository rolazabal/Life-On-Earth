event_inherited();

add_obj(0, 64, oPillar);
add_obj(64, 64, oPillar);
add_obj(64, 0, oPillar);
add_obj(0, 0, oPillar);
add_obj(32, 32, oChest);

set_chest();

chest.add_loot(global.Items.batteries, .70);
chest.add_loot(global.Items.hot_juice, .10);
chest.add_loot(global.Items.buff_juice, .10);
chest.add_loot(global.Items.invisibility_juice, .10);