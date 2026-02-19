//draw_set_color(c_fuchsia);
//draw_rectangle(x, y, h_lim, v_lim, false);
draw_set_font(font);

if (draw_i != -1) {
	for (i = 0; i <= draw_i; i ++) {
		draw_set_color(t_arr[i].color);
		draw_text(t_arr[i]._x + t_arr[i].x_off, t_arr[i]._y + t_arr[i].y_off, t_arr[i].char);
	}
} else {
	if (input == "") {
		instance_destroy();	
	} else {
		format(input);
		alarm[0] = t_arr[++draw_i].spd;
	}
}