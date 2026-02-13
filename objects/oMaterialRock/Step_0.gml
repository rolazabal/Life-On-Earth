// apply gravity
if (y < y_target) {
	y_spd += grav_spd;
	x += x_spd;
	y += y_spd;
} else {
	if (alarm[0] == -1) {
		alarm[0] = despawn_steps;	
	}
}