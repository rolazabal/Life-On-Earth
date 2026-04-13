if (control) {
	if (!complete && global.b_press) {
		skip();	
	}
	if (complete && !terminated && global.a_press) {
		terminated = true;	
	}
}

// apply effect
switch(effect) {
	case Effects.Shake:
		for (i = 0; i < t_len; i ++) {
			t_arr[i].x_off = random_range(0, 1);
			t_arr[i].y_off = random_range(0, 1);
		}
		break;
	case Effects.Sine:
		angle = (angle + 10) % 360;
		for (i = 0; i < t_len; i ++) {
			t_arr[i].x_off = lengthdir_x(2, angle + (5 * i));
			t_arr[i].y_off = lengthdir_y(2, angle + (5 * i));
		}
		break;
}