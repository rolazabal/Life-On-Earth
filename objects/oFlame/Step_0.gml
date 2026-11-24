if (!get_state()) {
	instance_destroy();
	exit;
}

if (!active) {
	exit;	
}

switch(state) {
	case States.normal:
		for (var i = 0; i < row_len; i ++) {
			var cur = rows[i];
	
			if (clockwise) {
				cur.dir = (cur.dir + spin_spd) % 360;
			} else {
				cur.dir = (cur.dir - spin_spd) % 360;
			}
	
			// collision check
			var c_x = x + 16;
			var c_y = y + 16;
			
			var x2 = c_x + lengthdir_x(radius, cur.dir);
			var y2 = c_y + lengthdir_y(radius, cur.dir);
	
			var inst = collision_line(c_x, c_y, x2, y2, oCollisionBox, false, true);
	
			cur.active = (inst == noone || inst.object_index == oPlayer || object_is_ancestor(inst.object_index, oMaterialParent));
			
			if (!cur.active) {
				cur.n_flames = 0;
				
				silent = true;
				continue;
			}
			
			silent = false;
			
			var length = (radius / flame_len) * cur.n_flames;
			
			x2 = c_x + lengthdir_x(length, cur.dir);
			y2 = c_y + lengthdir_y(length, cur.dir);
			
			inst = collision_line(c_x, c_y, x2, y2, oPlayer, false, true);
			
			if (inst != noone) {
				inst.knockback(10, point_direction(c_x, c_y, inst.x, inst.y));
			}
		}
		/*
		if (silent) {
			audio_stop_sound(radio);
		} else if (radio == noone && global.data.Settings.sfx) {
			radio = audio_play_sound(sfxFlamethrower, 2, true);
		}*/
		
		if (alarm[Alarms.normal.index] == -1) {
			alarm[Alarms.normal.index] = Alarms.normal.steps;	
		}
		break;
	case States.kb:
		apply_spd(spd, dir);
		
		if (alarm[Alarms.kb.index] == -1) {
			state = States.normal;	
		}
		break;
}
