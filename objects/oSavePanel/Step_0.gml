switch(state) {
	case States.Select:
		if (global.up_press) {
			c_box.select(false);
		}
		if (global.down_press) {
			c_box.select(true);
		}
		if (global.a_press) {
			exit;
			c_box.deactivate();
			oMenu.deactivate();
			var index = c_box.cursor;
			scr_save_game();
			scr_play_sfx(sfxPositive);
			if (index == 1) {
				update_desc(quit_text);
				state = States.Quit;
			} else {
				update_desc(continue_text);
				state = States.Save;
			}
		}
		break;
	case States.Quit:
		if (t_box.complete && global.a_press) {
			game_restart();
		}
		break;
	case States.Save:
		if (t_box.complete && global.a_press) {
			update_desc("");
			c_box.activate();
			oMenu.activate();
			state = States.Select;
		}
		break;
}