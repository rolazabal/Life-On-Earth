switch(state) {
	case States.Greeting:
		if (t_box.complete) {
			if (c_box == noone) {
				c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);
			} else if (c_box.active) {
				if (global.b_press) {
					c_box.cursor = opt_len - 1;
					
					global.a_press = true;
				}
				
				if (global.a_press) {
					scr_play_sfx(sfxConfirm);
					
					var selection = c_box.cursor;
					
					c_box.deactivate();
					
					switch(options[selection]) {
						case options[opt_len - 1]:
							ds_queue_enqueue(basura, c_box);
							
							ds_queue_enqueue(basura, t_box);
							
							c_box = noone;
							
							var diag = fetch_diag("goodbyes");
							
							var bye_len = array_length(diag);
							
							diag = diag[round(random_range(0, bye_len - 1))];
							
							t_box = scr_dialogue(diag, false);
							
							state = States.Farewell;
							
							break;
						default:
							instance_deactivate_object(t_box);
							
							instance_deactivate_object(c_box);
							
							new_panel(panels[selection]);
							
							state = States.Panel;
					}
				}
			}
		}
		break;
	case States.Farewell:
		if (!instance_exists(t_box)) {
			instance_destroy();
		}
		break;
	default:
		if (!instance_exists(p_cur)) {
			p_cur = noone;
			
			instance_activate_object(t_box);
			
			instance_activate_object(c_box);
			
			c_box.activate();
			
			state = States.Greeting;
		}
}