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

var x_off = 0;//(wHeight * (wRatio - 1)) / 2;

draw_surface(application_surface, x_off - 2, 0);
shader_reset();