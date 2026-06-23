if (!active) {
	exit;	
}

switch(state) {
	case States.target:
		if (instance_exists(oPlayer)) {
			var _x = oPlayer.x + sprite_get_width(sPlayerIdle) / 2;
			var _y = oPlayer.y + sprite_get_height(sPlayerIdle);
				
			if (point_distance(x + 16, y + 16, _x, _y) < radius) {
				if (alarm[0] > 4 && alarm[0] < target_steps - 20) { // magic numbers galore
					alarm[0] = 4; // faster when player spotted	
				}
				target_x = _x;
				target_y = _y;
			}
		}
		
		if (target_x == -1) {	
			var x_right = room_width - (x + 16 + radius);
			var x_left = x - 16 - radius;
			
			var dir = 0;
			
			if (x_right <= 0) {
				dir = random_range(90, 270);	
			} else if (x_left <= 0) {
				dir = random_range(-90, 90);	
			} else {
				dir = random_range(0, 360);
			}
			// distance between x - radius and 0 (and x + radius and room_width)
			// if negative, some angles point outside the map
			// any lengths below radius - that distance are fine tho
			
			var length = random_range(0, radius);
			target_x = x + lengthdir_x(length, dir);
			target_y = y + lengthdir_y(length, dir);
			
			target_x = clamp(target_x, 0, room_width);
			target_y = clamp(target_y, 0, room_height);
			
			alarm[0] = target_steps;
		}
		
		if (alarm[0] == -1) {
			state = States.travel;
		}
		break;
	case States.travel:
		x = lerp(x + 16, target_x, move_adv) - 16;
		y = lerp(y + 16, target_y, move_adv) - 16;
		
		if (point_distance(x + 16, y + 16, target_x, target_y) < 1) {
			target_x = -1;
			target_y = -1;
						
			if (instance_exists(oPlayer)) {
				var _x = oPlayer.x + sprite_get_width(sPlayerIdle) / 2;
				var _y = oPlayer.y + sprite_get_height(sPlayerIdle);
				
				if (point_distance(x + 16, y + 16, _x, _y) < attack_radius) {
					alarm[0] = 60;
					state = States.attack;
					exit;
				}
			}
			
			state = States.target;	
		}
		break;
	default:
		var inst = collision_rectangle(x - 16, y - 16, x + 16, y + 16, oPlayer, false, true);
		
		if (inst != noone) {
			//inst.knockback(10, point_direction(x, y, oPlayer.x, oPlayer.y));	
		}
		
		if (alarm[0] == -1) {
			state = States.target;	
		}
}