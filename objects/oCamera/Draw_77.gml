if (!outside) {
	exit;	
}

// shader
shader_set(shDayNight);

var prog_sine = sin((oGame.get_day_pct() + .2) * 2 * pi);
prog_sine = clamp(prog_sine, 0, 1);
shader_set_uniform_f(shader_get_uniform(shDayNight, "day_progress"), prog_sine);

surface_resize(application_surface, WINDOW_WIDTH, WINDOW_HEIGHT);
var surface_y = 0;
var surface_x = 0;

if (window_get_fullscreen()) {
	if (DISPLAY_WIDTH > DISPLAY_HEIGHT) {
		surface_resize(application_surface, DISPLAY_HEIGHT * PICTURE_RATIO, DISPLAY_HEIGHT);
		surface_x = (DISPLAY_WIDTH - (DISPLAY_HEIGHT * PICTURE_RATIO)) / 2;
	} else {
		surface_resize(application_surface, DISPLAY_WIDTH, DISPLAY_HEIGHT * (1 - PICTURE_RATIO));
		surface_y = (DISPLAY_HEIGHT - (DISPLAY_HEIGHT * (1 - PICTURE_RATIO))) / 2;
	}
}

draw_surface(application_surface, surface_x, surface_y);

shader_reset();