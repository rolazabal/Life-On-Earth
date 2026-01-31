menu_options = ["Tools", "Items", "Treasure", "Save", "Exit"];
menu_panels = [noone, noone, oTreasurePanel, oSavePanel, noone];

c_x1 = 0;
c_y1 = 64;
c_x2 = display_get_gui_width() / 4;
c_y2 = display_get_gui_height();

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, menu_options);
c_box.choices = menu_options;

selection = -1;

basura = ds_queue_create();

p_x1 = c_x2;
p_y1 = c_y1;
p_x2 = display_get_gui_width();
p_y2 = c_y2;

p_cur = noone;

function new_panel(_id) {
	if (p_cur != noone) {
		p_cur._delete();	
	}
	p_cur = instance_create_layer(0, 0, "Persistent", _id);
	p_cur.x1 = p_x1;
	p_cur.y1 = p_y1;
	p_cur.x2 = p_x2;
	p_cur.y2 = p_y2;
}

new_panel(oResourcesPanel);