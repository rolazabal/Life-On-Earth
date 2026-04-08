if (global.up_press) {
	y -= snap;
	y = clamp(y, y1, y_lim);
	collision_check();
}

if (global.down_press) {
	y += snap;
	y = clamp(y, y1, y_lim);
	collision_check();
}

if (global.right_press) {
	x += snap;
	x = clamp(x, x1, x_lim);
	collision_check();
}

if (global.left_press) {
	x -= snap;
	x = clamp(x, x1, x_lim);
	collision_check();
}