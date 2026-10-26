event_inherited();

add_obj(64, 64, oEnemySpawner);
add_obj(192, 64, oEnemySpawner);
add_obj(128, 64, oChest);
add_obj(256, 128, oBlock);
add_obj(256, 0, oBlock);
add_obj(128, 96, oBlock2Ver);
add_obj(128, 0, oBlock2Ver);
add_obj(0, 128, oBlock);
add_obj(0, 0, oBlock);

set_chest();

chest.add_loot(global.Items.invisibility_juice, .15);
chest.add_loot(global.Items.buff_juice, .15);
chest.add_loot(global.Items.batteries, .7);