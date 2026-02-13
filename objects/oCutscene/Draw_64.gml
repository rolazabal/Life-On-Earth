var o_len = array_length(overlays);
for (var i = o_len - 1; i >= 0; i --) {
	o = overlays[i];
	draw_sprite_ext(o._id, o.s_id, o._x, o._y, 1, 1, 0, c_white, o.alpha);
}

if (alarm[0] >= 0) {
	screen_alpha = alarm[0] / effect_time;
}

if (alarm[1] >= 0) {
	screen_alpha = (effect_time - alarm[1]) / effect_time;
}

draw_sprite_stretched_ext(sFade, 0, 0, 0, display_get_gui_width(), display_get_gui_height(), fade_color, 1 - screen_alpha);