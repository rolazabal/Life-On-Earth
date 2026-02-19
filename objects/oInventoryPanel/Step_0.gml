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
			update_list();
			// move the cursor back, but only if the item used was not first in the list
			if (index > 0) {
				c_box.cursor = index - 1;	
			}
		}
	}
}