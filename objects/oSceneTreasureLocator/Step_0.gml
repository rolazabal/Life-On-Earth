if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			CAM.disable_culling();
			
			seq ++;
		}
		break;
	case 1:
		// objects will be loaded this frame
		seq ++;
		break;
	case 2:
		for (var i = 0; i < instance_number(oTreasureChest); i ++) {
			var inst = instance_find(oTreasureChest, i);
			
			if (inst.get_state() == inst.default_state()) {
				t_inst = inst;
			}
		}
		
		if (t_inst != noone) {
			CAM.set_target(t_inst);
			CAM.find_target();
			CAM.set_target(noone);
			
			c_dir = point_direction(CAM.x, CAM.y, P_X, P_Y);
			c_dist = abs(point_distance(CAM.x, CAM.y, P_X, P_Y));
			
			d_box = scr_dialogue(DIAG_FOUND, false);
		} else {
			d_box = scr_dialogue(DIAG_NOT_FOUND, false);
		}
		
		CAM.enable_culling();
	
		seq ++;
		break;
	case 3:
		if (!instance_exists(d_box)) {
			fade_in(fade_steps);
			
			seq ++;
		}
		break;
	case 4:
		if (effect_time == -1) {
			if (t_inst == noone) {
				reac(UNWANTED);
			
				end_cutscene();
			}
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 5:
		if (alarm[C_ALARM] == -1) {
			seq ++;
		}	
		break;
	case 6:
		CAM.x += lengthdir_x(C_SPD, c_dir);
		CAM.y += lengthdir_y(C_SPD, c_dir);
			
		c_dist -= C_SPD;
		
		if (c_dist < C_SPD) {
			seq ++;	
		}
		break;
	case 7:
		CAM.set_target(oPlayer);
		
		reac(UNWANTED);
		
		end_cutscene();
		break;
}