if (!active) {
	exit;	
}

switch(state) {
	case States.Idle:
		if (find_target() < detect_radius) {
			//scr_play_sfx(sfxNegative);
			state = States.Chase;	
		}
		break;
	case States.Chase:
		var spawn_distance = point_distance(x, y, spawner.x, spawner.y);
		if (spawn_distance > bound) {
			despawn();
		}
		var dist = find_target();
		if (dist >= detect_radius) {
			state = States.Idle;	
		} else {
			dir = point_direction(x, y, t_x, t_y);
			apply_spd(spd, dir);
			var inst = collision_rectangle(x + b_x, y + b_y, x + b_x + width, y + b_y + height, oPlayer, false, true);
			if (inst != noone) {
				inst.knockback(5, dir);
				alarm[Alarms.Cooldown.index] = Alarms.Cooldown.steps;
				state = States.Cooldown;	
			}
		}
		break;
	case States.KB:
		apply_spd(kb_spd, kb_dir);				
		break;
}