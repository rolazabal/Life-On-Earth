draw_set_color(c_black);
draw_rectangle(x, y, h_lim, v_lim, false);
draw_set_font(font);

for (var i = 0; i <= draw_i; i ++) {
	draw_set_color(t_arr[i].color);
	draw_text(t_arr[i]._x + t_arr[i].x_off, t_arr[i]._y + t_arr[i].y_off, t_arr[i].char);
}

if (control && complete) {
	draw_sprite(sArrow, 1, h_lim - cursor_width, v_lim - cursor_width);	
}