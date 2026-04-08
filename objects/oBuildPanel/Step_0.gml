switch(state) {
	case States.Select:
		if (instance_exists(t_box)) {
			if (t_box.complete) {
				if (global.a_press) {
					ds_queue_enqueue(oShopMenu.basura, t_box);
					c_box.activate();
				}
			} else {
				if (global.b_press) {
					t_box.skip();	
				}
			}
			exit;
		}
		if (global.down_press) {
			c_box.select(true);
		}
		if (global.up_press) {
			c_box.select(false);	
		}
		if (global.a_press) {
			if (c_box.cursor == 0) {
				_delete();
			} else {
				c_box.deactivate();
				selected_type = c_box.cursor - 1;
				var cost = global.panel_types[selected_type].cost;
				var check = oShopMenu.transaction(cost);
				if (check) {
					room_persistent = true;
					room_goto(rTown);
					state = States.Transition;
				} else {
					scr_play_sfx(sfxNegative);
					t_box = scr_text(c_x1, c_y2, c_x2, global.gHeight, 2, deny_text, 0, false);	
				}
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