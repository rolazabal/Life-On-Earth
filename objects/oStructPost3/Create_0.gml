event_inherited();

add_obj(80, 80, oChest);
add_obj(144, 144, oDrill);
add_obj(0, 64, oPlate);
add_obj(64, 0, oPlate);
add_obj(128, 64, oPlate);
add_obj(64, 128, oPlate);

set_chest();

chest.add_loot(global.Items.invisibility_juice, .15);
chest.add_loot(global.Items.buff_juice, .15);
chest.add_loot(global.Items.mega_batteries, .7);