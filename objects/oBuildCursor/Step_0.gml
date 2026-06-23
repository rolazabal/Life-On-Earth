if (global.up_press) {
	move(false);
	check_key = Keys.Up;
	alarm[0] = global.held_initial_steps;
}

if (global.down_press) {
	move(false);
	check_key = Keys.Down;
	alarm[0] = global.held_initial_steps;
}

if (global.right_press) {
	move(true);
	check_key = Keys.Right;
	alarm[0] = global.held_initial_steps;
}

if (global.left_press) {
	move(true);
	check_key = Keys.Left;
	alarm[0] = global.held_initial_steps;
}