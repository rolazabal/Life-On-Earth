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
			var trans = oShopMenu.transaction(cost);
			if (trans) {
				state = States.Success;
				scr_play_sfx(sfxUpgrade);
				oGame.upgrade_solar_panel(panels[panel_index]);
				t_box = scr_dialogue(oShopMenu.fetch_diag("upgrade-done"), false);
			} else {
				state = States.Fail;
				scr_play_sfx(sfxNegative);
				t_box = scr_dialogue(oShopMenu.fetch_diag("upgrade-deny2"), false);
			}
		}
		break;
	case States.Fail:
		if (!instance_exists(t_box)) {
			state = States.Select;
		}
		break;
	case States.Success:
		if (!instance_exists(t_box)) {
			return_to_shop();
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