function scr_draw_hp_bar(_x, _y, width, height) {
	if (hp >= max_hp) {
		return;
	}

	draw_set_color(c_black);
	draw_rectangle(_x, _y, _x + width, _y + height, false);
	
	var x_off = (hp / max_hp) * width;
	
	draw_set_color(c_red);
	draw_rectangle(_x, _y, _x + x_off, _y + height, false);
}