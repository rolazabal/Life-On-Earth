if (c_box.len > 0) {
	if (global.up_press) {
		c_box.select(false);
		update_desc();
	}
	if (global.down_press) {
		c_box.select(true);
		update_desc();
	}
	if (global.a_press) {
		var index = c_box.cursor;
		var item = global.data.Inventory[index];
		var used = script_execute(item.use_script); // items may have use conditions that need to be met
		if (used) {
			array_delete(global.data.Inventory, index, 1);
			var len = c_box.len;
			var start = c_box.draw_i;
			update_list();
			// move the cursor back, but only if the item used was the last in the list
			if (index != 0) {
				c_box.cursor = (index == len - 1) ? index - 1 : index;
				c_box.draw_i = start;
			}
		}
	}
}