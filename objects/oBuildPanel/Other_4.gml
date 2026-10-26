if (room == rTown) {
	//global.Interface.Hud.set_opaque(false);
	state = States.Place;
	global.Interface.Bots.hide();
	cursor = instance_create_layer(64, 64, "Instances", oBuildCursor);
	cursor.initialize(selected_type, 0);
	global.Interface.Camera.set_target(cursor);
	global.Interface.Hud.display_tip(place_tip);
} else {
	room_persistent = false;
	global.Interface.Camera.set_target(oPlayer);
	global.Interface.Camera.find_target();
	global.Interface.Hud.display_hp();
	c_box.activate();
	state = States.Select;	
}