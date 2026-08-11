if (global.debug) {
	draw_set_color(c_red);
	draw_circle(x + 16, y + 16, detect_radius, true);

	draw_set_font(fDebug);
	draw_text(x, y - 16, string(id) + ", " + string(spawner));
	draw_text(x, y - 8, string(state));
}

if (state == States.Idle) {
	draw_sprite(sprite_index, idle_img, x, y);
	exit;
}

if (state == States.Fade) {
	draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_white, alarm[2] / fade_steps);
	exit;
}

draw_shadow();

if (alarm[Alarms.Knockback.index] > -1) {
	draw_sprite(sprite_index, kb_img, x, y);
} else {
	angle += angle_icr;
	angle = angle % 360;
	
	var y_off = sin(angle);

	draw_sprite(sprite_index, image_index, x, y + y_off);

	image_index ++;
	if (image_index >= chase_img_no) {
		image_index = 0;
	}
}

scr_draw_hp_bar(x, y - spr_y_origin / 2, hp_bar_width, hp_bar_height);