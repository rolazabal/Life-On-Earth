if (global.up_press) {
	y -= snap;
	y = clamp(y, 0, y_lim - 64);
}

if (global.down_press) {
	y += snap;
	y = clamp(y, 0, y_lim - 64);
}

if (global.right_press) {
	x += snap;
	x = clamp(x, 0, x_lim - 64);
}

if (global.left_press) {
	x -= snap;
	x = clamp(x, 0, x_lim - 64);
}

buildable = !place_meeting(x, y, oCollisionBox);