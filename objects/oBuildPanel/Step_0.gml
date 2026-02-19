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
				var p = {index: 0, type: 0, active: false, efficiency: 100, _x: 0, _y: 0, _id: noone};
				p.index = global.data.Cluster.next_panel_index ++;
				p.type = selected_type;
				p._x = cursor.x;
				p._y = cursor.y;
				array_push(global.data.Cluster.panels, p);
				instance_destroy(cursor);
				return_to_shop();
				state = States.End;
			} else {
				scr_play_sfx(sfxNegative);	
			}
		}
		break;
}