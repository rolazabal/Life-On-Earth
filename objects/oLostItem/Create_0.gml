event_inherited();

function place() {
	// find a space for this item
	var tries = 3;
	x = round(random_range(64, room_width - 64 * 2));
	y = round(random_range(64, room_height - 64* 2));
	while (tries > 0 && collision_rectangle(x, y, x + 16, y + 16, oCollisionBox, false, true) != noone) {
		x = round(random_range(64, room_width - 64 * 2));
		y = round(random_range(64, room_height - 64* 2));
		tries --;
	}
}

function talk() {
	scene_generic(oSceneLostItem);// self);
}