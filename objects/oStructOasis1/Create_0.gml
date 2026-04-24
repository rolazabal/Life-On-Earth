// Inherit the parent event
event_inherited();

add_obj(0, 0, oOasis1);

add_obj(3 * 32, 0, oCollisionBox);
add_obj(4 * 32, 0, oCollisionBox);
add_obj(5 * 32, 0, oCollisionBox);
add_obj(6 * 32, 0, oCollisionBox);

add_obj(1 * 32, 1 * 32, oCollisionBox);
add_obj(2 * 32, 1 * 32, oCollisionBox);
add_obj(3 * 32, 1 * 32, oCollisionBox);
add_obj(4 * 32, 1 * 32, oCollisionBox);
add_obj(6 * 32, 1 * 32, oCollisionBox);
add_obj(7 * 32, 1 * 32, oCollisionBox);

add_obj(1 * 32, 2 * 32, oCollisionBox);
add_obj(2 * 32, 2 * 32, oCollisionBox);
add_obj(4 * 32, 2 * 32, oChest);
add_obj(7 * 32, 2 * 32, oCollisionBox);
add_obj(8 * 32, 2 * 32, oCollisionBox);

add_obj(0, 3 * 32, oCollisionBox);
add_obj(1 * 32, 3 * 32, oCollisionBox);
add_obj(7 * 32, 3 * 32, oCollisionBox);
add_obj(8 * 32, 3 * 32, oCollisionBox);
add_obj(9 * 32, 3 * 32, oCollisionBox);

add_obj(0, 4 * 32, oCollisionBox);
add_obj(1 * 32, 4 * 32, oCollisionBox);
add_obj(2 * 32, 4 * 32, oCollisionBox);
add_obj(8 * 32, 4 * 32, oCollisionBox);
add_obj(9 * 32, 4 * 32, oCollisionBox);

add_obj(1 * 32, 5 * 32, oCollisionBox);
add_obj(2 * 32, 5 * 32, oCollisionBox);
add_obj(3 * 32, 5 * 32, oCollisionBox);
add_obj(7 * 32, 5 * 32, oCollisionBox);
add_obj(8 * 32, 5 * 32, oCollisionBox);
add_obj(9 * 32, 5 * 32, oCollisionBox);

add_obj(3 * 32, 6 * 32, oCollisionBox);
add_obj(4 * 32, 6 * 32, oCollisionBox);
add_obj(7 * 32, 6 * 32, oCollisionBox);
add_obj(8 * 32, 6 * 32, oCollisionBox);
add_obj(9 * 32, 6 * 32, oCollisionBox);

add_obj(6 * 32, 7 * 32, oCollisionBox);
add_obj(7 * 32, 7 * 32, oCollisionBox);

set_chest();
chest.add_loot(global.Items.hot_juice, 0.25);
chest.add_loot(global.Items.buff_juice, 0.25);
chest.add_loot(global.Items.bread_crumbs, .5);