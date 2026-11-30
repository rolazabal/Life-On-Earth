if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			dorian.move_char(global.Directions.N, DORIAN_SPD, DORIAN_DIST);
			
			seq ++;
		}
		break;
	case 1:
		if (dorian.distance == 0) {
			scr_play_sfx(INVENTION_SFX);
			
			alarm[C_ALARM] = WAIT_STEPS / 2;
			
			seq ++;
		}
		break;
	case 2:
		if (alarm[C_ALARM] == -1) {
			dorian.move_char(global.Directions.S, DORIAN_SPD, DORIAN_DIST);
			
			seq ++;
		}
		break;
	case 3:
		if (dorian.distance == 0) {
			diag = scr_dialogue(fetch_diag("line2"), false);
			
			seq ++;
		}
		break;
	case 4:
		if (!instance_exists(diag)) {
			end_cutscene();	
		}
		break;
}