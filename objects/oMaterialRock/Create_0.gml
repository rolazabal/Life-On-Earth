despawn_steps = 10 * 60;

// y target
y_target = y + round(random_range(-8, 8));

// set intial speeds for animation
x_spd = round(random_range(-8, 8));
y_spd = round(random_range(-8, -10));

// give it a little push
y += y_spd;

// fall gravity
grav_spd = 2;

function collect() {
	global.data.Resources.rock ++;
	scr_play_sfx(sfxPickup);
	instance_destroy();	
}