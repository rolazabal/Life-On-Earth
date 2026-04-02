switch(state) {
	case States.Select:
		if (global.b_press) {
			return_to_shop();
			exit;
		}
		if (global.right_press) {
			select_next_panel(true);
		}
		if (global.left_press) {
			select_next_panel(false);
		}
		if (global.a_press) {
			state = States.Transaction;
			var trans = oShopMenu.transaction(cost);
			if (trans) {
				scr_play_sfx(sfxPositive);
				panels[panel_index].efficiency = 100;
				t_box = scr_dialogue([[transaction_text, 2, 0]], false);
			} else {
				scr_play_sfx(sfxNegative);
				t_box = scr_dialogue([[transaction_fail_text, 2, 0]], false);
			}
			var panel = panels[panel_index];
		}
		break;
	case States.Transaction:
		if (!instance_exists(t_box)) {
			state = States.Select;
		}
		break;
	case States.Error:
		if (!instance_exists(t_box)) {
			_delete();	
		}
		break;
	case States.Question:
		if (!instance_exists(t_box)) {
			room_persistent = true;
			room_goto(rTown);
			state = States.Transition;
		}
		break;
}