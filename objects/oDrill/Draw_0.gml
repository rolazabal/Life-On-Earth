draw_set_color(c_black);

if (state == States.attack) {
	draw_set_color(c_red);
}

draw_sprite(sDrill, image_index, x, y);
//draw_circle(x, y, 8, false);

draw_set_color(c_red);
draw_circle(target_x, target_y, 8, true);

if (state == States.target) {
	draw_set_color(c_blue);
	draw_circle(x + 16, y + 16, radius, true);	
}