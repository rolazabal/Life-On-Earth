if (draw_i != -1) {
	// apply effect
	switch(effect) {
		case Effects.Shake:
			for (i = 0; i < t_len; i ++) {
				t_arr[i].x_off = random_range(1, 4);
				t_arr[i].y_off = random_range(1, 4);
			}
			break;
		case Effects.Sine:
			angle = (angle + 10) % 360;
			for (i = 0; i < t_len; i ++) {
				t_arr[i].x_off = lengthdir_x(8, angle + (5 * i));
				t_arr[i].y_off = lengthdir_y(4, angle + (5 * i));
			}
			break;
		default:
			break;
	}
	
	/*
	// interaction
	if (complete) {	
		next = keyboard_check_pressed(ord("Z"));
		if (next) {
			instance_destroy();	
		}
	} else {
		skip = keyboard_check_pressed(ord("X"));
		if (skip) {
			draw_i = t_len - 1;	
		}
	}
	*/
}