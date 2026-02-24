if (room == rTown) {
	state = States.Place;
	instance_deactivate_object(oBot);
	cursor = instance_create_layer(64, 64, "Instances", oBuildCursor);
	cursor.type = selected_type;
	cursor.initialize();
	global.Interface.Camera.set_target(cursor);
	global.Interface.Hud.display_tip(place_tip);
} else {
	room_persistent = false;
	c_box.activate();
	if (state == States.Built) {
		_delete();
	} else {
		state = States.Select;
	}
}