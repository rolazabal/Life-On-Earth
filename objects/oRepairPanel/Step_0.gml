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
			if (panels[panel_index].efficiency > 66) {
				t_box = scr_dialogue(oShopMenu.fetch_diag("repair-deny3"), false);
				exit;
			}
			var trans = oShopMenu.transaction(cost);
			if (trans) {
				scr_play_sfx(sfxUpgrade);
				panels[panel_index].efficiency = 100;
				panels[panel_index]._id.refresh();
				t_box = scr_dialogue(oShopMenu.fetch_diag("repair-done"), false);
			} else {
				scr_play_sfx(sfxNegative);
				t_box = scr_dialogue(oShopMenu.fetch_diag("repair-deny2"), false);
			}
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