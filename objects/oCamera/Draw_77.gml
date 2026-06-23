if (!outside) {
	exit;	
}

// shader
shader_set(shDayNight);

var prog_sine = sin((oGame.get_day_pct() + .2) * 2 * pi); 
prog_sine = clamp(prog_sine, 0, 1);
shader_set_uniform_f(shader_get_uniform(shDayNight, "day_progress"), prog_sine);
//show_debug_message(string(prog_sine));

surface_resize(application_surface, wHeight * wRatio, wHeight);
var surface_y = 0;
var surface_x = (wWidth - wHeight * wRatio) / 2;

if (window_get_fullscreen()) {
	surface_resize(application_surface, dHeight * wRatio, dHeight);
	surface_y = dHeight / 2 - wHeight / 2;
	surface_x = dWidth / 2 - (wHeight * wRatio) / 2;
}

draw_surface(application_surface, surface_x, surface_y);

shader_reset();