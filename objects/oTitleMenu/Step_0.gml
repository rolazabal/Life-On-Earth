 switch(state) {
	case States.Reset:
		if (global.up_press) {
			c_box2.select(false);
		}
		
		if (global.down_press) {
			c_box2.select(true);	
		}
		
		if (global.a_press) {
			var selection = c_box2.cursor;
			instance_destroy(c_box2);
			if (selection == 1) {
				c_box.activate();
				state = States.Select;
			} else {
				instance_destroy(c_box);
				instance_destroy();
				scr_delete_save();
				oGame.start_session();
			}
		}
		break;
	case States.Guide:
		if (global.b_press) {
			state = States.Select;
			c_box.activate();	
		}
		break;
	default:
		if (global.up_press) {
			c_box.select(false);
		}
		
		if (global.down_press) {
			c_box.select(true);	
		}
	
		if (global.a_press) {
			var selection = c_box.cursor;
			c_box.deactivate();
			switch(selection) {
				case 2:
					c_box2 = scr_choice(c_x2, c_y1, c_x2 + confirm_box_width, c_y1 + confirm_box_height, confirm_choices);
					state = States.Reset;
					break;
				case 1:
					state = States.Guide;
					break;
				case 0:
					instance_destroy(c_box);
					instance_destroy();
					oGame.start_session();
					break;
			}
		}
 }