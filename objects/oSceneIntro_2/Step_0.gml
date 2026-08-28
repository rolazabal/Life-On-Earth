if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (alarm[C_ALARM] == -1) {
			room = rDesert;
			
			seq ++;
		}
		break;
	case 1:
		// room start code sets up camera
		break;
	case 2:
		// move camera
		camera.x += X_SPEED;
		camera.y += Y_SPEED;
		
		if (alarm[C_ALARM] == -1) {
			fade_out(fade_steps);
			
			seq ++;
		}
		break;
	case 3:
		camera.x += X_SPEED;
		camera.y += Y_SPEED;
		
		if (effect_time == -1) {
			// fade done
			camera.disable_culling();
			
			seq ++;
		}
		break;
	case 4:
		// find treasure
		camera.x = START_DESERT_X;
		camera.y = START_DESERT_Y;
			
		camera.enable_culling();
			
		alarm[C_ALARM] = WAIT_STEPS;
			
		seq ++;
		break;
	case 5:
		if (alarm[C_ALARM] == -1) {
			// show treasure
			fade_in(fade_steps);
			
			seq ++;
		}
		break;
	case 6:
		if (effect_time == -1) {
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 7:
		if (alarm[C_ALARM] == -1) {
			fade_out(fade_steps);
			
			seq ++;
		}
		break;
	case 8:
		if (effect_time == -1) {
			instance_deactivate_layer("Instances");
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 9:
		if (alarm[C_ALARM] == -1) {
			diag = scr_dialogue([["...^^.^^.^^^^^...^^^.....^^.^^....^^^^^^.^^^^^.^^^^^.....^^^^^!", 2, 0]], true);
			
			seq ++;
		}
		break;
	case 10:
		if (!instance_exists(diag)) {
			diag = scr_dialogue([["you seem to have... booted?", 2, 0]], false);
			
			seq ++;
		}
		break;
	case 11:
		if (!instance_exists(diag)) {
			room = rTown;
			
			seq ++;
		}
		break;
	case 12:
		// room start code
		break;
	case 13:
		player.activate();
	
		end_cutscene();
		break;
}