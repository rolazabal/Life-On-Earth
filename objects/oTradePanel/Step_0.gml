if (c_box.active) {
	if (global.right_press) {
		number += 1;
	}
	
	if (global.left_press) {
		number -= 1;
	}
	
	if (global.right_press || global.left_press) {
		scr_play_sfx(sfxCursor);
		
		number = clamp(number, n_range[0], n_range[1]);
		
		held = !global.left_press;
		
		alarm[0] = global.held_initial_steps;
	}

	if (global.b_press) {
		_delete();
		exit;
	}
	
	if (global.a_press) {
		c_box.deactivate();
		var item = inventory[c_box.cursor];
		// TODO: calc this somehwere where it can be reused
		var n_cost = get_number_cost(item.cost)
		// TODO: change transaction code in shop to separate the check with the deduction of resources, then we can perform the check to show visually whether the player can purchase something
		//var trans = oShopMenu.transaction(n_cost);
		var trans = global.Interface.Game.can_afford_cost(n_cost);
		
		if (trans) {
			global.Interface.Game.deduct_cost(n_cost, (parent.object_index == oShopMenu));
			
			repeat (number) {
				array_push(global.data.Inventory, item);
			}
			
			scr_play_sfx(sfxPositive);
			
			ds_queue_enqueue(parent.basura, t_box);
			t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, trade_text, 2, 0, false, true);
		} else {
			scr_play_sfx(sfxNegative);
			
			ds_queue_enqueue(parent.basura, t_box);
			t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, deny_text, 2, 0, false, true);		
		}
	}
} else if (t_box.terminated) {
	c_box.activate();
	update_desc();
}