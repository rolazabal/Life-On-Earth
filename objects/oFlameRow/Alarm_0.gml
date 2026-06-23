if (active) {
	if (n_flames < row_len) {
		n_flames ++;
		alarm[0] = flame_delay;
	}
} else {
	if (n_flames > 0) {
		n_flames --;
		alarm[0] = flame_delay;
	} else {
		alarm[1] = 0;	
	}
}