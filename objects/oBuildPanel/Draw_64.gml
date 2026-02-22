switch(state) {
	case States.Select:
		var c = c_box.cursor - 1;
		if (c > -1) {
			draw_sprite_ext(global.panel_types[c].sprite, 0, c_x2, c_y1 + 32, 4, 4, 0, c_white, 1);
		}
		break;
	case States.Place:
		draw_set_color(c_white);
		draw_set_font(fText);
		draw_text(0, 300, "b: back, a: build here");
		break;
}