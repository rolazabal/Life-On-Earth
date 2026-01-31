if (global.up_press) {
	y -= snap;	
}

if (global.down_press) {
	y += snap;
}

if (global.right_press) {
	x += snap;
}

if (global.left_press) {
	x -= snap;	
}

buildable = !place_meeting(x, y, oCollisionBox);