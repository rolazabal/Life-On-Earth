if (!active) {
	exit;	
}

if (!c_box.active && global.b_press) {
	new_panel(oResourcesPanel);
	c_box.activate();
	exit;
}

if (c_box.active && global.b_press) {
	instance_destroy(p_cur);
	instance_destroy(c_box);
	instance_destroy();
	exit;
}

if (c_box.active && global.a_press) {
	var selection = c_box.cursor;
	c_box.deactivate();
	scr_play_sfx(sfxConfirm);
	if (selection == last) {
		instance_destroy(p_cur);
		instance_destroy(c_box);
		instance_destroy();
		exit;
	}
	var _id = panels[selection];
	if (_id != noone) {
		new_panel(_id);
	}
}