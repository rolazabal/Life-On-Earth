if (room == rTown) {
	state = States.Select;
	global.Interface.Hud.set_opaque(true);
	global.Interface.Bots.hide();
	global.Interface.Camera.set_target(global.data.Cluster.panels[panels[panel_index]]._id);
	global.Interface.Camera.find_target();
	global.Interface.Hud.display_tip(select_tip);
} else {
	global.Interface.Hud.set_opaque(false);
	global.Interface.Camera.set_target(oPlayer);
	global.Interface.Camera.find_target();
	room_persistent = false;
	_delete();
}