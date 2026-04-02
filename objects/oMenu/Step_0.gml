if (killed) {
	exit;	
}

if (global.up_press) {
	c_box.select(false);	
}
if (global.down_press) {
	c_box.select(true);
}
if (active && !c_box.active && global.b_press) {
	new_panel(oResourcesPanel);
	c_box.activate();
}
if (c_box.active && global.a_press) {
	var selection = c_box.cursor;
	c_box.deactivate();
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