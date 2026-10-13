if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (alarm[C_ALARM] == -1) {
			room_goto(rDesert);
			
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
			//camera.disable_culling();
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 4:
		if (alarm[C_ALARM] == -1) {
			//fade_in(0);
			
			//load three overlays
			//new_overlay black bg
			new_overlay(sFrames, 1, 0, 0, 1, 0); // alpha 0 image
			new_overlay(sFrames, 0, 0, 0, 1, 0); // alpha 0 white
			
			alarm[C_ALARM] = FLASH_STEPS;
			
			seq ++;
		}
		break;
	case 5:
		// white in
		overlays[1].alpha = (FLASH_STEPS - alarm[C_ALARM]) / FLASH_STEPS;
	
		if (alarm[C_ALARM] == -1) {
			overlays[0].alpha = 1;
			
			alarm[C_ALARM] = FLASH_STEPS;
			
			scr_play_sfx(FLASH_SFX);
			
			seq ++;
		}
		break;
	case 6:
		// white out
		overlays[1].alpha = alarm[C_ALARM] / FLASH_STEPS;
		
		if (alarm[C_ALARM] == -1) {
			alarm[C_ALARM] = WAIT_STEPS - fade_steps;
		
			seq ++;
		}
		break;
	case 7:
		// look at picture
		if (alarm[C_ALARM] == -1) {
			alarm[C_ALARM] = fade_steps;
			
			seq ++;
		}
		break;
	case 8:
		// fade out picture
		overlays[0].alpha = alarm[C_ALARM] / fade_steps;
		
		if (alarm[C_ALARM] == -1) {
			camera.disable_culling();
			
			alarm[C_ALARM] = WAIT_STEPS; 
			
			seq ++;
		}
		break;
	case 9:
		// find treasure
		var inst = instance_find(oTreasureChest, 0);
			
		camera.set_target(inst);
		camera.find_target();
		camera.enable_culling();
		
		fade_in(fade_steps);
			
		seq ++;
		break;
	case 10:
		if (effect_time == -1) {
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;	
		}
		break;
	case 11:
		// show treasure
		if (alarm[C_ALARM] == -1) {
			// white in
			alarm[C_ALARM] = FLASH_STEPS;
			
			scr_play_sfx(FLASH_SFX);
			
			seq ++;
		}
		break;
	case 12:
		overlays[1].alpha = (FLASH_STEPS - alarm[C_ALARM]) / FLASH_STEPS;
		
		if (alarm[C_ALARM] == -1) {
			instance_deactivate_layer("Instances");
			
			overlays[0].img ++;
			overlays[0].alpha = 1;
			
			alarm[C_ALARM] = FLASH_STEPS;
			
			seq ++;
		}
		break;
	case 13:
		overlays[1].alpha = alarm[C_ALARM] / FLASH_STEPS;
		
		if (alarm[C_ALARM] == -1) {
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 14:
		if (alarm[C_ALARM] == -1) {
			overlays[1].img = overlays[0].img + 1;
			
			alarm[C_ALARM] = fade_steps;
			
			seq ++;
		}
		break;
	case 15:
		overlays[1].alpha = (fade_steps - alarm[C_ALARM]) / fade_steps;
	
		if (alarm[C_ALARM] == -1) {
			new_overlay(sFrames, 0, 0, 0, 1, 0);
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 16:
		overlays[2].alpha = (WAIT_STEPS - alarm[C_ALARM]) / WAIT_STEPS;
	
		if (alarm[C_ALARM] == -1) {
			room_goto(rTown);
			
			seq ++;
		}
		break;
	case 17:
		// room start code
		break;
	case 18:
		if (alarm[C_ALARM] == -1) {
			skipp.move_char(global.Directions.S, SKIPP_SPD, SKIPP_DIST);
			
			seq ++;
		}
		break;
	case 19:
		if (skipp.distance == 0) {		
			alarm[C_ALARM] = SKIPP_TURN_STEPS;
			
			seq ++;
		}
		break;
	case 20:
		if (alarm[C_ALARM] == -1) {
			skipp.dir = global.Directions.W;
			
			alarm[C_ALARM] = SKIPP_TURN_STEPS;
			
			seq ++;
		}
		break;
	case 21:
		if (alarm[C_ALARM] == -1) {
			skipp.dir = global.Directions.S;
			
			alarm[C_ALARM] = SKIPP_TURN_STEPS;
			
			seq ++;
		}
		break;
	case 22:
		if (alarm[C_ALARM] == -1) {
			skipp.dir = global.Directions.E;
			
			alarm[C_ALARM] = SKIPP_TURN_STEPS / 2;
			
			seq ++;
		}
		break;
	case 23:
		if (alarm[C_ALARM] == -1) {
			skipp.hop();
			
			seq ++;
		}
		break;
	case 24:
		if (!skipp.hopping) {
			skipp.move_char(global.Directions.S, SKIPP_SPD * 2, player.y - skipp.y);
			
			seq ++;
		}
		break;
	case 25:
		if (skipp.distance == 0) {
			skipp.move_char(global.Directions.E, SKIPP_SPD * 2, player.x - skipp.x - 32);
			
			seq ++;
		}
		break;
	case 26:
		if (skipp.distance == 0) {
			alarm[C_ALARM] = SKIPP_TURN_STEPS / 2;
			
			seq ++;
		}
		break;
	case 27:
		if (alarm[C_ALARM] == -1) {
			skipp.hop();
			
			seq ++;
		}
		break;
	case 28:
		if (!skipp.hopping) {
			skipp.hop();
			
			seq ++;
		}
		break;
	case 29:
		if (!skipp.hopping) {
			alarm[C_ALARM] = SKIPP_WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 30:
		if (alarm[C_ALARM] == -1) {
			fade_out(fade_steps);
			
			seq ++;
		}
		break;
	case 31:
		if (effect_time == -1) {
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 32:
		if (alarm[C_ALARM] == -1) {
			instance_destroy(player);
			
			instance_destroy(skipp);
			
			room_goto(rHQ);
			
			seq ++;	
		}
		break;
	case 33:
		// room start code
		break;
	case 34:
		if (effect_time == -1) {
			global.Interface.Hud.pull();
	
			player.activate();
	
			end_cutscene();
		}
		break;
}

if (!global.debug) {
	exit;
}

if (global.a_press) {
	if (seq < 17) {
		seq = 16;
		
		alarm[C_ALARM] = -1;
	
		while (array_length(overlays) < 3) {
			new_overlay(sShadow, 0, 0, 0, 0, 0);
		}
	} else if (seq < 33) {
		seq = 32;
		
		alarm[C_ALARM] = -1;
	}
}