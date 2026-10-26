event_inherited();

add_obj(96, 192, oPillar);
add_obj(192, 192, oPillar);
add_obj(96, 96, oPillar);
add_obj(128, 176, oWallVer);
add_obj(128, 96, oWallVer);
add_obj(192, 128, oWallHor);
add_obj(256, 32, oPillar);
add_obj(32, 32, oPillar);
add_obj(256, 256, oPillar);
add_obj(32, 256, oPillar);
add_obj(160, 112, oChest);
add_obj(288, 96, oPillar);
add_obj(288, 192, oPillar);
add_obj(192, 288, oPillar);
add_obj(96, 288, oPillar);
add_obj(0, 192, oPillar);
add_obj(0, 96, oPillar);
add_obj(192, 0, oPillar);
add_obj(96, 0, oPillar);

set_chest();

chest.add_loot(global.Items.battery, .35);
chest.add_loot(global.Items.batteries, .35);
chest.add_loot(global.Items.hot_juice, .15);
chest.add_loot(global.Items.buff_juice, .15);