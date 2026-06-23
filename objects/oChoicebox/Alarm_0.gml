if (held == 0) {
	// up
	if (global.v_in < 0) {
		select(false, true);
		alarm[0] = global.held_steps;
	}
} else {
	// down
	if (global.v_in > 0) {
		select(true, true);
		alarm[0] = global.held_steps;
	}
}