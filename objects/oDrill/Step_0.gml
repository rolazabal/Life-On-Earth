if (!active) {
	exit;	
}

switch(state) {
	case States.Target:
		if (instance_exists(oPlayer)) {
			var _x = oPlayer.x + sprite_get_width(sPlayerIdle) / 2;
			var _y = oPlayer.y + sprite_get_height(sPlayerIdle);
				
			if (point_distance(x + 16, y + 16, _x, _y) < radius && !place_meeting(_x, _y, oPlate)) {
				if (alarm[Alarms.Action.index] > 4 && alarm[Alarms.Action.index] < target_steps - 20) { // magic numbers galore
					alarm[Alarms.Action.index] = 4; // faster when player spotted	
				}
				target_x = _x;
				target_y = _y;
			}
		}
		
		if (target_x == -1) {
			var variation = random_range(90, 270) / 2;
			
			dir = random_range(dir - variation, dir + variation);
			
			var length = random_range(0, radius);
			target_x = x + lengthdir_x(length, dir);
			target_y = y + lengthdir_y(length, dir);
			
			var x_out = target_x - room_width;
			var y_out = target_y - room_height;
			
			var out = (target_x < 0 || x_out > 0);
			
			if (out) {
				if (target_x < 0) {
					x_out = target_x;
				}
			} else {
				x_out = 0;	
			}
			
			if (target_y < 0 || y_out > 0) {
				out = true;
				
				if (target_y < 0) {
					y_out = target_y;
				}
			} else {
				y_out = 0;
			}
			
			if (out) {
				dir = point_direction(x_out, y_out, 0, 0);
				
				target_x = x + lengthdir_x(radius, dir);
				target_y = y + lengthdir_y(radius, dir);
			}
			
			alarm[Alarms.Action.index] = target_steps;
		}
		
		if (alarm[Alarms.Action.index] == -1) {
			state = States.Travel;
			
			scr_play_sfx(sfxHitRock);
		}
		break;
	case States.Travel:
		x = lerp(x + 16, target_x, move_adv) - 16;
		y = lerp(y + 16, target_y, move_adv) - 16;
		
		if (point_distance(x + 16, y + 16, target_x, target_y) < 1) {
			target_x = -1;
			target_y = -1;
						
			if (instance_exists(oPlayer)) {
				var _x = oPlayer.x + sprite_get_width(sPlayerIdle) / 2;
				var _y = oPlayer.y + sprite_get_height(sPlayerIdle);
				
				if (point_distance(x + 16, y + 16, _x, _y) < attack_radius && !place_meeting(x, y, oPlate)) {
					do_attack();
					exit;
				}
			}
			
			state = States.Target;	
		}
		break;
	default:
		if (alarm[Alarms.Action.index] < 0) {
			state = States.Target;
			break;
		}
		
		if (was_hit) {
			break;
		}
		
		var inst = collision_rectangle(x - 16, y - 16, x + 16, y + 16, oPlayer, false, true);
		
		if (inst != noone) {
			inst.knockback(10, point_direction(x, y, oPlayer.x, oPlayer.y));	
		}
}