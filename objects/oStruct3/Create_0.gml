// Inherit the parent event
event_inherited();

//add_obj(0, 0, oEnemySpawner);
add_obj(3 * 32, 0, oPillar);
add_obj(6 * 32, 0, oPillar);
add_obj(9 * 32, 0, oPillar);
//add_obj(12 * 32, 0, oEnemySpawner);

add_obj(0, 3 * 32, oPillar);
add_obj(3 * 32, 3 * 32, oPillar);
add_obj(9 * 32, 3 * 32, oPillar);
add_obj(12 * 32, 3 * 32, oPillar);

add_obj(0, 9 * 32, oPillar);
add_obj(3 * 32, 9 * 32, oPillar);
add_obj(9 * 32, 9 * 32, oPillar);
add_obj(12 * 32, 9 * 32, oPillar);

add_obj(0, 6 * 32, oPillar);
//add_obj(3 * 32, 6 * 32, oEnemySpawner);
add_obj(6 * 32, 6 * 32, oTreasureChest);
add_obj(/*9 */7 * 32, 6 * 32, oEnemySpawner);
add_obj(12 * 32, 6 * 32, oPillar);

add_obj(3 * 32, 12 * 32, oPillar);
add_obj(9 * 32, 12 * 32, oPillar);

add_obj(3 * 32, 15 * 32, oPillar);
add_obj(6 * 32, 15 * 32, oEnemySpawner);
add_obj(9 * 32, 15 * 32, oPillar);

add_obj(3 * 32, 18 * 32, oPillar);
add_obj(6 * 32, 18 * 32, oPillar);
add_obj(9 * 32, 18 * 32, oPillar);

add_obj(6 * 32, 19 * 32, oSign);
set_sign("The treasure is up ahead :)");

add_obj(6 * 32, 21 * 32, oStructLocalizer);
