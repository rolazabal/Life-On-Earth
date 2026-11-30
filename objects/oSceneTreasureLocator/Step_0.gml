if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			if (treasure == noone) {
				diag = scr_dialogue(fetch_diag("not-found"), false);
			} else {
				CAM.set_target(noone);
				CAM.x = treasure._x + 16;
				CAM.y = treasure._y + 16;
				
				c_dir = point_direction(CAM.x, CAM.y, P_X, P_Y);
				c_dist = abs(point_distance(CAM.x, CAM.y, P_X, P_Y));
			
				diag = scr_dialogue(fetch_diag("found"), false);
			}
			
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(diag)) {
			fade_in(fade_steps);
			
			seq ++;
		}
		break;
	case 2:
		if (effect_time == -1) {
			if (treasure == noone) {
				reac(global.SCENE_UNWANTED_OBJECTS);
			
				end_cutscene();
			}
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 3:
		if (alarm[C_ALARM] == -1) {
			seq ++;
		}	
		break;
	case 4:
		CAM.x += lengthdir_x(C_SPD, c_dir);
		CAM.y += lengthdir_y(C_SPD, c_dir);
			
		c_dist -= C_SPD;
		
		if (c_dist <= C_SPD) {
			seq ++;	
		}
		break;
	case 5:
		CAM.set_target(oPlayer);
		
		reac(global.SCENE_UNWANTED_OBJECTS);
		
		end_cutscene();
		break;
}