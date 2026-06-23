// Inherit the parent event
event_inherited();

add_obj(3 * 32, 4 * 32, oBlock);
add_obj(4 * 32, 4 * 32, oBlock);
add_obj(5 * 32, 4 * 32, oBlock);
add_obj(6 * 32, 4 * 32, oBlock);
add_obj(7 * 32, 4 * 32, oBlock);
add_obj(8 * 32, 4 * 32, oBlock);
add_obj(9 * 32, 4 * 32, oBlock);
add_obj(10 * 32, 4 * 32, oBlock);
add_obj(11 * 32, 4 * 32, oBlock);
add_obj(12 * 32, 4 * 32, oBlock);
add_obj(13 * 32, 4 * 32, oBlock);
add_obj(17 * 32, 4 * 32, oBlock);
add_obj(18 * 32, 4 * 32, oBlock);
add_obj(19 * 32, 4 * 32, oBlock);
add_obj(20 * 32, 4 * 32, oBlock);

add_obj(3 * 32, 8 * 32, oBlock);
add_obj(4 * 32, 8 * 32, oBlock);
add_obj(5 * 32, 8 * 32, oBlock);
add_obj(6 * 32, 8 * 32, oBlock);
add_obj(7 * 32, 8 * 32, oBlock);
add_obj(8 * 32, 8 * 32, oBlock);
add_obj(9 * 32, 8 * 32, oBlock);
add_obj(10 * 32, 8 * 32, oBlock);
add_obj(11 * 32, 8 * 32, oBlock);
add_obj(12 * 32, 8 * 32, oBlock);
add_obj(13 * 32, 8 * 32, oBlock);
add_obj(17 * 32, 8 * 32, oBlock);
add_obj(18 * 32, 8 * 32, oBlock);
add_obj(19 * 32, 8 * 32, oBlock);
add_obj(20 * 32, 8 * 32, oBlock);

add_obj(13 * 32, 0 * 32, oBlock);
add_obj(14 * 32, 0 * 32, oBlock);
add_obj(15 * 32, 0 * 32, oBlock);
add_obj(16 * 32, 0 * 32, oBlock);
add_obj(17 * 32, 0 * 32, oBlock);

add_obj(13 * 32, 12 * 32, oBlock);
add_obj(14 * 32, 12 * 32, oBlock);
add_obj(15 * 32, 12 * 32, oBlock);
add_obj(16 * 32, 12 * 32, oBlock);
add_obj(17 * 32, 12 * 32, oBlock);

add_obj(20 * 32, 5 * 32, oBlock);
add_obj(20 * 32, 6 * 32, oBlock);
add_obj(20 * 32, 7 * 32, oBlock);

add_obj(13 * 32, 1 * 32, oBlock);
add_obj(13 * 32, 2 * 32, oBlock);
add_obj(13 * 32, 3 * 32, oBlock);
add_obj(13 * 32, 9 * 32, oBlock);
add_obj(13 * 32, 10 * 32, oBlock);
add_obj(13 * 32, 11 * 32, oBlock);

add_obj(17 * 32, 1 * 32, oBlock);
add_obj(17 * 32, 2 * 32, oBlock);
add_obj(17 * 32, 3 * 32, oBlock);
add_obj(17 * 32, 9 * 32, oBlock);
add_obj(17 * 32, 10 * 32, oBlock);
add_obj(17 * 32, 11 * 32, oBlock);

add_obj(1 * 32, 6 * 32, oEnemySpawner);
add_obj(15 * 32, 3 * 32, oEnemySpawner);
add_obj(15 * 32, 9 * 32, oEnemySpawner);

add_obj(14 * 32, 11 * 32, oChest);
set_chest();
chest.add_loot(global.Items.invisibility_juice, 0.25);
chest.add_loot(global.Items.attract_juice, 0.25);
chest.add_loot(global.Items.buff_juice, .5);

add_obj(18 * 32, 6 * 32, oTreasureChest_2);
/*
add_obj(0 * 32, 0 * 32, oBlock);
add_obj(1 * 32 * 32, 0 * 32, oBlock);
add_obj(2 * 32 * 32, 0 * 32, oBlock);
add_obj(3 * 32 * 32, 0 * 32, oBlock);
add_obj(4 * 32 * 32, 0 * 32, oBlock);
add_obj(5 * 32 * 32, 0 * 32, oBlock);
add_obj(6 * 32 * 32, 0 * 32, oBlock);
add_obj(7 * 32 * 32, 0 * 32, oBlock);
add_obj(8 * 32 * 32, 0 * 32, oBlock);
add_obj(9 * 32 * 32, 0 * 32, oBlock);
add_obj(10 * 32 * 32, 0 * 32, oBlock);
add_obj(11 * 32 * 32, 0 * 32, oBlock);
add_obj(12 * 32 * 32, 0 * 32, oBlock);
add_obj(13 * 32 * 32, 0 * 32, oBlock);
add_obj(14 * 32 * 32, 0 * 32, oBlock);
add_obj(15 * 32 * 32, 0 * 32, oBlock);
add_obj(16 * 32 * 32, 0 * 32, oBlock);
add_obj(17 * 32 * 32, 0 * 32, oBlock);
add_obj(18 * 32 * 32, 0 * 32, oBlock);
add_obj(21 * 32 * 32, 0 * 32, oBlock);
add_obj(22 * 32 * 32, 0 * 32, oBlock);
add_obj(23 * 32 * 32, 0 * 32, oBlock);
add_obj(24 * 32 * 32, 0 * 32, oBlock);

add_obj(0 * 32, 1 * 32 * 32, oBlock);
add_obj(1 * 32 * 32, 1 * 32 * 32, oEnemySpawner);
add_obj(12 * 32 * 32, 1 * 32 * 32, oEnemySpawner);
add_obj(18 * 32 * 32, 1 * 32 * 32, oBlock);
add_obj(21 * 32 * 32, 1 * 32 * 32, oBlock);
add_obj(24 * 32 * 32, 1 * 32 * 32, oBlock);

add_obj(0 * 32, 2 * 32 * 32, oBlock);
add_obj(24 * 32 * 32, 2 * 32 * 32, oBlock);

add_obj(0 * 32, 3 * 32 * 32, oBlock);
add_obj(24 * 32 * 32, 3 * 32 * 32, oBlock);

add_obj(0 * 32, 4 * 32 * 32, oBlock);
add_obj(19.5 * 32 * 32, 4 * 32 * 32, oChest);
add_obj(24 * 32 * 32, 4 * 32 * 32, oBlock);

add_obj(0 * 32, 5 * 32 * 32, oBlock);
add_obj(1 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(2 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(11 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(12 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(13 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(14 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(15 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(16 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(17 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(18 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(19 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(20 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(21 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(22 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(23 * 32 * 32, 5 * 32 * 32, oBlock);
add_obj(24 * 32 * 32, 5 * 32 * 32, oBlock);

add_obj(6.5 * 32 * 32, 6.5 * 32 * 32, oTreasureChest_2);

add_obj(0 * 32, 8 * 32 * 32, oBlock);
add_obj(1 * 32 * 32, 8 * 32 * 32, oBlock);
add_obj(2 * 32 * 32, 8 * 32 * 32, oBlock);
add_obj(11 * 32 * 32, 8 * 32 * 32, oBlock);
add_obj(12 * 32 * 32, 8 * 32 * 32, oBlock);
add_obj(13 * 32 * 32, 8 * 32 * 32, oBlock);

add_obj(0 * 32, 9 * 32 * 32, oBlock);
add_obj(13 * 32 * 32, 9 * 32 * 32, oBlock);

add_obj(0 * 32, 10 * 32 * 32, oBlock);
add_obj(13 * 32 * 32, 10 * 32 * 32, oBlock);

add_obj(0 * 32, 11 * 32 * 32, oBlock);
add_obj(5 * 32 * 32, 11 * 32 * 32, oBlock);
add_obj(8 * 32 * 32, 11 * 32 * 32, oBlock);
add_obj(13 * 32 * 32, 11 * 32 * 32, oBlock);

add_obj(0 * 32, 12 * 32 * 32, oBlock);
add_obj(1 * 32 * 32, 12 * 32 * 32, oEnemySpawner);
add_obj(5 * 32 * 32, 12 * 32 * 32, oBlock);
add_obj(8 * 32 * 32, 12 * 32 * 32, oBlock);
add_obj(12 * 32 * 32, 12 * 32 * 32, oEnemySpawner);
add_obj(13 * 32 * 32, 12 * 32 * 32, oBlock);

add_obj(0 * 32, 13 * 32 * 32, oBlock);
add_obj(1 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(2 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(3 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(4 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(5 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(8 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(9 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(10 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(11 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(12 * 32 * 32, 13 * 32 * 32, oBlock);
add_obj(13 * 32 * 32, 13 * 32 * 32, oBlock);
*/