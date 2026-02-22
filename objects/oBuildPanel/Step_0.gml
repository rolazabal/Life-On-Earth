switch(state) {
	case States.Select:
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
				selected_type = c_box.cursor - 1;
				room_persistent = true;
				room_goto(rTown);
				c_box.deactivate();
				state = States.Transition;
			}
		}
		break;
	case States.Place:
		if (global.b_press) {
			return_to_shop();
			state = States.Transition;	
		}
		if (global.a_press) {
			if (cursor.buildable) {
				oGame.create_panel(cursor.x, cursor.y - sprite_get_yoffset(global.panel_types[selected_type].sprite), selected_type);
				instance_destroy(cursor);
				return_to_shop();
				state = States.End;
			} else {
				scr_play_sfx(sfxNegative);	
			}
		}
		break;
}