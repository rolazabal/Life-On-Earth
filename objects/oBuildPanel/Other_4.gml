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
	if (state == States.End) {
		global.Interface.Hud.set_opaque(false);
		ds_queue_enqueue(oShopMenu.basura, c_box);
		scr_play_sfx(sfxBuild);
		t_box = scr_dialogue([[build_text, 2, 0]], false);
	} else {
		global.Interface.Hud.set_opaque(true);
		c_box.activate();
		state = States.Select;	
	}
}