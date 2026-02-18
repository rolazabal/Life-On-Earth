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
			var list = variable_struct_get_names(item.cost);
			var len = array_length(list);
			var can_buy = true;
			for (var i = 0; i < len && can_buy; i ++) {
				var on_hand = global.data.Resources[$ list[i]];
				var price = item.cost[$ list[i]];
				var net = on_hand - price;
				if (net < 0) {
					can_buy = false;
				}
			}
			if (can_buy) {
				array_push(global.data.Inventory, item);
				ds_queue_enqueue(oShopMenu.basura, t_box);
				t_box = scr_text(x1, t_box_y, x2, y2, 1, "Thanks!!!!!!!!!!!!!!", 0);
			} else {
				ds_queue_enqueue(oShopMenu.basura, t_box);
				t_box = scr_text(x1, t_box_y, x2, y2, 1, "You don't have enough materials...", 0);		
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