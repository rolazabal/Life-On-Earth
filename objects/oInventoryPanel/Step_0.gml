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
		var scr = global.data.Inventory[index].use_script;
		if (scr == noone) {
			exit;	
		}
		var used = script_execute(scr); // items may have use conditions that need to be met
		if (used) {
			array_delete(global.data.Inventory, index, 1);
			if (used == 2) {
				_delete();
				oMenu._delete();
				exit;
			}
			var len = c_box.len;
			var start = c_box.draw_i;
			update_list();
			// move the cursor back, but only if the item used was the last in the list
			if (index != 0) {
				c_box.cursor = (index == len - 1) ? index - 1 : index;
				c_box.draw_i = start;
			}
		} else {
			scr_play_sfx(sfxNegative);	
		}
	}
}