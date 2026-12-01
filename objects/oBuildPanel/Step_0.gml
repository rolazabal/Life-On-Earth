switch(state) {
	case States.Select:
		if (instance_exists(t_box)) {
			if (t_box.terminated) {
				ds_queue_enqueue(oShopMenu.basura, t_box);
				c_box.activate();
			}
			exit;
		}
		if (global.b_press) {
			_delete();
			exit;
		}
		if (global.a_press) {
			c_box.deactivate();
			var cost = global.panel_types[selected_type].cost;
			var check = global.Interface.Game.can_afford_cost(cost);
			if (check) {
				room_persistent = true;
				room_goto(rTown);
				state = States.Transition;
			} else {
				scr_play_sfx(sfxNegative);
				
				var diag = oShopMenu.fetch_diag("build-deny")[0];
				
				t_box = scr_text(c_x1, c_y2, c_x2, global.GUI_HEIGHT, diag[0], diag[1], diag[2], false, true);
			}
		}
		break;
	case States.Place:
		if (global.a_press) {
			if (cursor.buildable) {
				var cost = global.panel_types[selected_type].cost;
				global.Interface.Game.deduct_cost(cost, true);
				
				global.Interface.Game.create_solar_panel(cursor.x, cursor.y, selected_type);
				
				instance_destroy(cursor);
				
				global.Interface.Game.handle_panels();
				
				//return_to_shop();
				scr_play_sfx(sfxBuild);
				
				global.Interface.Hud.display_hp();
				
				t_box = scr_dialogue(oShopMenu.fetch_diag("build"), false);
				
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
			return_to_shop();
			state = States.Transition;
		}
		break;
}