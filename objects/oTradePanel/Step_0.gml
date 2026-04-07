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
			var item = stock[c_box.cursor - 1];
			var trans = oShopMenu.transaction(item.cost);
			if (trans) {
				array_push(global.data.Inventory, item);
				scr_play_sfx(sfxPositive);
				ds_queue_enqueue(oShopMenu.basura, t_box);
				t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, 1, trade_text, 0, false);
			} else {
				scr_play_sfx(sfxNegative);
				ds_queue_enqueue(oShopMenu.basura, t_box);
				t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, 1, deny_text, 0, false);		
			}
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