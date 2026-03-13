//draw_set_color(c_red);
//draw_circle(x + 16, y + 16, detect_radius, true);
/*
draw_set_font(fDebug);
draw_text(x, y - 16, string(id) + ", " + string(spawner));
draw_text(x, y - 8, string(state));
*/
if (state == States.Idle) {
	draw_sprite(sEnemy, 4, x, y);
	exit;
}

draw_sprite(sShadow, 0, x + 8, y + 16 + 8);

if (alarm[1] >= 0) {
	draw_sprite(sEnemy, 1, x, y);
} else {

	angle += .5;
	if (angle > 360) {
		angle = angle % 360;
	}
	var y_off = sin(angle);

	draw_sprite(sEnemy, img, x, y + y_off);

	img ++;
	if (img == 4) {
		img = 0;
	}

}

if (hp != max_hp) {
	draw_set_color(c_black);
	draw_rectangle(x, y, x + hp_bar_width, y + 2, false);
	draw_set_color(c_red);
	var hp_bar_x = (hp / max_hp) * hp_bar_width;
	draw_rectangle(x, y, x + hp_bar_x, y + 2, false);
}

//draw_rectangle(x + b_x, y + b_y, x + b_x + width, y + b_y + height, false);