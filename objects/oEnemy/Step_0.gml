if (!active) {
	exit;	
}

switch(state) {
	case States.Idle:
		audio_stop_sound(radio);
	
		if (find_target() < detect_radius) {
			//scr_play_sfx(sfxNegative);
			state = States.Chase;
		}
		break;
	case States.Chase:
		if (!audio_is_playing(radio) && global.data.Settings.sfx) {
			// this works because settings page is accessed after deactivating this isntance
			audio_sound_pitch(sfxSentry, 2 + random_range(0, 0.25));
			radio = audio_play_sound(sfxSentry, 2, true);
		}
	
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
			var _list = ds_list_create();
			var num = collision_rectangle_list(x + b_x, y + b_y, x + b_x + width, y + b_y + height, oPlayer, false, true, _list, false);
			for (var i = 0; i < num; i ++) {
				var inst = _list[| i];
				if (inst.object_index == oPlayer) {
					inst.knockback(5, dir);
					alarm[Alarms.Cooldown.index] = Alarms.Cooldown.steps;
					state = States.Cooldown;	
				}
			}
			ds_list_destroy(_list);
			/*
			var inst = collision_rectangle(x + b_x, y + b_y, x + b_x + width, y + b_y + height, oPlayer, false, true);
			if (inst != noone) {
				inst.knockback(5, dir);
				alarm[Alarms.Cooldown.index] = Alarms.Cooldown.steps;
				state = States.Cooldown;	
			}
			*/
		}
		break;
	case States.KB:
		audio_stop_sound(radio);
	
		apply_spd(kb_spd, kb_dir);				
		break;
}