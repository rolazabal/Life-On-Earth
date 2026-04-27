switch(state) {
	case States.Select:
		if (instance_exists(t_box)) {
			if (t_box.terminated) {
				ds_queue_enqueue(oShopMenu.basura, t_box);
				c_box.activate();
			}
			exit;
		}
		if (global.down_press) {
			c_box.select(true);
			selected_type = c_box.cursor;
		}
		if (global.up_press) {
			c_box.select(false);	
			selected_type = c_box.cursor;
		}
		if (global.b_press) {
			_delete();
			exit;
		}
		if (global.a_press) {
			c_box.deactivate();
			var cost = global.panel_types[selected_type].cost;
			var check = oShopMenu.transaction(cost);
			if (check) {
				room_persistent = true;
				room_goto(rTown);
				state = States.Transition;
			} else {
				scr_play_sfx(sfxNegative);
				t_box = scr_text(c_x1, c_y2, c_x2, global.gHeight, deny_text, 2, 0, false, true);	
			}
		}
		break;
	case States.Place:
		if (global.a_press) {
			if (cursor.buildable) {
				oGame.create_solar_panel(cursor.x, cursor.y, selected_type);
				instance_destroy(cursor);
				return_to_shop();
				state = States.End;
			} else {
				scr_play_sfx(sfxNegative);	
			}
			exit;
		}
		if (global.b_press) {
			return_to_shop();
			state = States.Transition;
		}
		break;
	case States.End:
		if (!instance_exists(t_box)) {
			_delete();	
		}
		break;
}