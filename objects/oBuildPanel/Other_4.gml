if (room == rTown) {
	state = States.Place;
	cursor = instance_create_layer(64, 64, "Instances", oBuildCursor);
	cursor.type = selected_type;
	// BUG: fix this offset
	cursor.y += sprite_get_yoffset(global.panel_types[selected_type].sprite);
	oCamera.set_target(cursor);
} else {
	room_persistent = false;
	c_box.activate();
	if (state == States.End) {
		_delete();
	} else {
		state = States.Select;
	}
}