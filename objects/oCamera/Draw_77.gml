if (!outside) {
	exit;	
}

// shader
shader_set(shDayNight);

var prog_sine = sin((global.day_progress + .2) * 2 * pi); 
prog_sine = clamp(prog_sine, 0, 1);
//show_debug_message(string(prog_sine));
shader_set_uniform_f(shader_get_uniform(shDayNight, "day_progress"), prog_sine);
//show_debug_message(string(prog_sine));

surface_resize(application_surface, 1068, 768);
draw_surface(application_surface, 0, 0);
shader_reset();