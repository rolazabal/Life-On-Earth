if (room == rTown) {
	state = States.Place;
	cursor = instance_create_layer(64, 64, "Instances", oBuildCursor);
	cursor.type = selected_type;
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