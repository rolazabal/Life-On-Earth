if (c_box.active) {
	if (global.up_press) {
		c_box.select(false);
		update_desc();
	}
	if (global.down_press) {
		c_box.select(true);
		update_desc();
	}
	if (global.a_press) {
		if (c_box.cursor == 0) {
			_delete();	
		} else {
			c_box.deactivate();
			ds_queue_enqueue(oShopMenu.basura, t_box);
			t_box = scr_text(x1, t_box_y, x2, y2, 1, "You don't have enough materials...", 0);
		}
	}
} else {
	if (t_box.complete) {
		if (global.a_press) {
			c_box.activate();
			update_desc();
		}
	} else {
		if (global.b_press) {
			t_box.skip();	
		}
	}
}