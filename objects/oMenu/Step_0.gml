if (global.up_press) {
	c_box.select(false);	
}
if (global.down_press) {
	c_box.select(true);
}
if (!c_box.active && global.b_press) {
	selection = -1;
	new_panel(oResourcesPanel);
	c_box.activate();
}
if (c_box.active && global.a_press) {
	selection = c_box.cursor;
	c_box.deactivate();
	if (selection == 4) {
		instance_destroy(c_box);
		instance_destroy(p_cur);
		instance_destroy();
	} else {
		switch(menu_options[selection]) {
			case menu_options[2]:
				new_panel(menu_panels[2]);
				break;
			case menu_options[3]:
				new_panel(menu_panels[3]);
				break;
		}
	}
}