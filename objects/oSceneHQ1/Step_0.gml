if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (player.y < PLAYER_Y) {
			player.apply_spd(PLAYER_SPD, global.Directions.S);
		} else {
			player.y = PLAYER_Y;
			
			player.dir = global.Directions.E;
			
			player.anim_state = player.AnimStates.IDLE;
			
			scr_play_sfx(sfxDoor);
			
			skipp = instance_create_layer(SKIPP_X, SKIPP_Y, "Instances", oCharMovement);
			
			skipp.move_char(global.Directions.N, SKIPP_SPD, SKIPP_Y - PLAYER_Y);
			
			seq ++;	
		}
		break;
	case 1:
		if (skipp.distance == 0) {
			skipp.dir = global.Directions.W;
			
			alarm[C_ALARM] = PAUSE_STEPS;
			
			seq ++;
		}
		break;
	case 2:
		if (alarm[C_ALARM] == -1) {
			skipp.hop();
			
			seq ++;
		}
		break;
	case 3:
		if (!skipp.hopping) {
			skipp.move_char(global.Directions.W, SKIPP_SPD, skipp.x - player.x - 32);
			
			seq ++;
		}
		break;
	case 4:
		if (skipp.distance == 0) {
			diag = scr_dialogue(fetch_diag("line1"), false);
			
			seq ++;
		}
		break;
	case 5:
		if (!instance_exists(diag)) {
			alarm[C_ALARM] = PAUSE_STEPS;
			
			seq ++;
		}
		break;
	case 6:
		if (alarm[C_ALARM] == -1) {
			diag = scr_dialogue(fetch_diag("line2"), false);	
			
			seq ++;
		}
		break;
	case 7:
		if (!instance_exists(diag)) {
			skipp.dir = global.Directions.N;
			
			diag = scr_dialogue(fetch_diag("line3"), false);
			
			seq ++;
		}
	case 8:
		if (!instance_exists(diag)) {
			skipp.dir = global.Directions.W;
			
			diag = scr_dialogue(fetch_diag("line4"), false);
			
			seq ++;
		}
	case 9:
		if (!instance_exists(diag)) {
			scr_play_sfx(sfxPickup);
			
			diag = scr_dialogue(fetch_diag("line5"), false);
			
			seq ++;
		}
		break;
	case 10:
		if (!instance_exists(diag)) {
			scene_generic(oSceneMenu);
			
			var next_scene = scene_generic(oSceneHQ2);
			
			next_scene.player = player;
			next_scene.skipp = skipp;
			
			end_cutscene();
		}
		break;
}