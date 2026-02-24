switch(state) {
	case States.Select:
		var c = c_box.cursor - 1;
		if (c < 0) {
			exit;
		}
		// draw cost
		draw_sprite_ext(global.panel_types[c].sprite, 0, c_x2, c_y1 + 32, 4, 4, 0, c_white, 1);
		break;
}