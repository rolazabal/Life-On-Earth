if (global.up_press) {
	y -= snap;
	y = clamp(y, 0, y_lim);
	buildable = !place_meeting(x, y, oCollisionBox);
}

if (global.down_press) {
	y += snap;
	y = clamp(y, 0, y_lim);
	buildable = !place_meeting(x, y, oCollisionBox);
}

if (global.right_press) {
	x += snap;
	x = clamp(x, 0, x_lim);
	buildable = !place_meeting(x, y, oCollisionBox);
}

if (global.left_press) {
	x -= snap;
	x = clamp(x, 0, x_lim);
	buildable = !place_meeting(x, y, oCollisionBox);
}