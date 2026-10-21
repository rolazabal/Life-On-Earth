function scr_set_var(var_str, value) {
	if (global.data.Progress.bad_end) {
		return;	
	}
	
	global.clock_vars[$ var_str] = value;
}