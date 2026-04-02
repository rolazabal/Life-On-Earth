if (room == rTown) {
	state = States.Select;
	global.Interface.Bots.hide();
	global.Interface.Camera.set_target(panels[panel_index]._id);
	global.Interface.Camera.find_target();
	global.Interface.Hud.display_tip(select_tip);
} else {
	room_persistent = false;
	_delete();
	/*
	if (state == States.Built) {
		_delete();
	} else {
		state = States.Select;
	}
	*/
}