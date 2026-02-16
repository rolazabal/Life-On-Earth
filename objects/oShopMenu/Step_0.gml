switch(state) {
	case States.Greeting:
		if (t_box.complete) {
			if (c_box == noone) {
				c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);	
			} else if (c_box.active) {
				if (global.up_press) {
					c_box.select(false);
				}
				if (global.down_press) {
					c_box.select(true);	
				}
				if (global.a_press) {
					var selection = c_box.cursor;
					c_box.deactivate();
					switch(options[selection]) {
						case options[4]:
							ds_queue_enqueue(basura, c_box);
							ds_queue_enqueue(basura, t_box);
							c_box = noone;
							t_box = scr_text(t_x1, t_y1, c_x2, t_y2, text_spd, goodbyes[0], text_effect);
							state = States.Farewell;
							break;
						default:
							state = States[$ options[selection]];
					}
				}
			}
		} else {
			if (global.b_press) {
				t_box.skip();	
			}
		}
		break;
	case States.Farewell:
		if (t_box.complete) {
			if (global.a_press) {
				instance_destroy(t_box);
				instance_destroy();
			}
		} else {
			if (global.b_press) {
				t_box.skip();	
			}
		}
		break;
	default:
		if (p_cur == noone) {
			instance_deactivate_object(t_box);
			instance_deactivate_object(c_box);
			if (state = States.Trade) {
				new_panel(oTradePanel);	
			}
			if (state = States.Build) {
				new_panel(oBuildPanel);
			}
		} else if (!instance_exists(p_cur)) {
			p_cur = noone;
			instance_activate_object(t_box);
			instance_activate_object(c_box);
			c_box.activate();
			state = States.Greeting;
		}
}