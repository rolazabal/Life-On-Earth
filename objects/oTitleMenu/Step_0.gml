 switch(state) {
	case States.Reset:
		if(global.b_press) {
			c_box2.cursor = 1;
			global.a_press = true;
		}
		
		if (global.a_press) {
			scr_play_sfx(sfxConfirm);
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
			exit;
		}
		break;
	case States.Guide:
		if (global.b_press) {
			state = States.Select;
			c_box.activate();	
		}
		break;
	case States.Settings:
		if (global.b_press) {
			panel._delete();
			state = States.Select;
			c_box.activate();
		}
		break;
	default:
		if (global.a_press) {
			scr_play_sfx(sfxConfirm);
			var selection = c_box.cursor;
			c_box.deactivate();
			// we do a little trolling
			if (selection == 2) {
				if (new_game) {
					selection = 3;
				}
			} else if (selection == 3) {
				if (new_game) {
					selection = 4;
				}
			}
			switch(selection) {
				case 2:
					c_box2 = scr_choice(c_x1 - CONFIRM_BOX_WIDTH, c_y1, c_x1, 0/*c_y1 * 2*/, confirm_choices);
					c_box2.cursor ++;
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
				case 3:
					state = States.Settings;
					panel = instance_create_layer(0, c_y1, "Persistent", oSettingsPanel);
					panel.menu = id;
					panel.y1 = c_y1;
					panel.y2 = c_box.y2;
					if (global.DEMO) {
						panel.y2 += c_box.y2 - c_y1;
					}
					panel.x2 = c_x1;
					break; // settings
				case 4:
					game_end();
					break;
			}
		}
		
		var t_key = global.debug && keyboard_check_pressed(ord("T"));
		
		if (t_key) {
			room_goto(rStructure1);	
		}
		break;
 }
 
 angle = (angle + .05) % 360;