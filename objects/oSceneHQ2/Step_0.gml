if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			end_cutscene();	
		}
		break;
	case 1:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.E, SKIPP_SPD, SKIPP_X - skipp.x);
			
			seq ++;
		}
		break;
	case 2:
		oPlayer.anim_state = oPlayer.AnimStates.WALK;
			
		oPlayer.apply_spd(SKIPP_SPD, global.Directions.E);
	
		if (skipp.distance = 0) {
			skipp.move_char(global.Directions.N, SKIPP_SPD, skipp.y - SKIPP_Y);
			
			seq ++;
		}
		break;
	case 3:
		if (player.x < SKIPP_X) {
			oPlayer.apply_spd(SKIPP_SPD, global.Directions.E);
		} else {
			oPlayer.x = SKIPP_X;
			
			oPlayer.dir = global.Directions.N;
			
			oPlayer.apply_spd(SKIPP_SPD, global.Directions.N);
		}
		
		if (skipp.distance = 0) {
			skipp.move_char(global.Directions.E, SKIPP_SPD, 64);
			
			seq ++;
		}
		break;
	case 4:
		if (player.y > SKIPP_Y) {
			oPlayer.apply_spd(SKIPP_SPD, global.Directions.N);	
		} else {
			oPlayer.dir = global.Directions.E;
			
			oPlayer.anim_state = oPlayer.AnimStates.IDLE;	
		}
		
		if (skipp.distance = 0) {
			skipp.move_char(global.Directions.N, SKIPP_SPD, 64);
			
			seq ++;
		}
		break;
	case 5:
		if (skipp.distance = 0) {
			oPlayer.dir = global.Directions.N;
			
			skipp.move_char(global.Directions.W, SKIPP_SPD, 64);
			
			seq ++;
		}
		break;
	case 6:
		if (skipp.distance = 0) {
			skipp.dir = global.Directions.S;
			
			diag = scr_dialogue(fetch_diag("line3"), false);
			
			seq ++;
		}
		break;
	case 7:
		if (!instance_exists(diag)) {
			scr_play_sfx(sfxGetSword);
			
			diag = scr_dialogue(fetch_diag("line4"), false);
			
			seq ++;
		}
		break;
	case 8:
		if (!instance_exists(diag)) {
			scr_save_game();
			
			instance_create_layer(skipp.x, skipp.y, "Instances", oSkipp);
			
			instance_destroy(skipp);
			
			player.activate();
			
			end_cutscene();
		}
		break;
}