// apply gravity
if (y < y_target) {
	y_spd += grav_spd;
	x += x_spd;
	y += y_spd;
} else {
	depth = scr_get_depth("Instances");
	inst = collision_rectangle(x, y, x + 16, y + 16, oPlayer, false, true);
	if (inst != noone) {
		collect();	
	}
	if (alarm[0] == -1) {
		alarm[0] = despawn_steps;	
	}
}