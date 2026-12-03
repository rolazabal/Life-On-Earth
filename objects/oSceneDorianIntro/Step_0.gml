if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			global.Interface.Bots.hide();
			
			dorian = instance_create_layer(DORIAN_X, DORIAN_Y, "Instances", oCharMovement);
			
			dorian.sprite_index = sMagic;
			
			dorian.dir = global.Directions.S;
			
			global.Interface.Camera.set_target(dorian);
			global.Interface.Camera.find_target();
			
			fade_in(fade_steps);
			
			seq ++;
		}
		break;
	case 1:
		if (effect_time == -1) {
			alarm[C_ALARM] = WAIT_STEPS / 4;
			
			seq ++;
		}
		break;
	case 2:
		if (alarm[C_ALARM] == -1) {
			scr_play_sfx(FIX_SFX);
			
			alarm[C_ALARM] = WAIT_STEPS / 2;
			
			seq ++;
		}
		break;
	case 3:
		if (alarm[C_ALARM] == -1) {
			dorian.move_char(global.Directions.W, DORIAN_SPD, 96);
			
			seq ++;
		}
		break;
	case 4:
		if (dorian.distance == 0) {
			dorian.dir = global.Directions.S;
			
			alarm[C_ALARM] = WAIT_STEPS / 2;
			
			seq ++;
		}
		break;
	case 5:
		if (alarm[C_ALARM] == -1) {
			scr_play_sfx(FIX_SFX);
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;	
		}
		break;
	case 6:
		if (alarm[C_ALARM] == -1) {
			dorian.move_char(global.Directions.E, DORIAN_SPD, 96);
			
			seq ++;
		}
		break;
	case 7:
		if (dorian.distance == 0) {
			dorian.dir = global.Directions.S;
			
			alarm[C_ALARM] = WAIT_STEPS / 2;
			
			seq ++;
		}
		break;
	case 8:
		if (alarm[C_ALARM] == -1) {
			diag = scr_dialogue(fetch_diag("line1"), false);
			
			seq ++;
		}
		break;
	case 9:
		if (!instance_exists(diag)) {
			oPlayer.x = PLAYER_X;
			oPlayer.y = PLAYER_Y;
			oPlayer.dir = global.Directions.W;
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			
			seq ++;
		}
		break;
	case 10:
		if (oPlayer.x > dorian.x) {
			oPlayer.apply_spd(PLAYER_SPD, global.Directions.W);
		} else {
			oPlayer.x = dorian.x;
			oPlayer.dir = global.Directions.N;
			oPlayer.anim_state = oPlayer.AnimStates.IDLE;
			
			global.Interface.Camera.set_target(oPlayer);
			
			dorian.move_char(global.Directions.E, DORIAN_SPD, 32);
			
			seq ++;
		}
		break;
	case 11:
		if (dorian.distance == 0) {
			dorian.move_char(global.Directions.S, DORIAN_SPD, oPlayer.y - dorian.y - 32);
			
			seq ++;
		}
		break;
	case 12:
		if (dorian.distance == 0) {
			dorian.dir = global.Directions.W;
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 13:
		if (alarm[C_ALARM] == -1) {
			dorian.dir = global.Directions.S;
			
			alarm[C_ALARM] = WAIT_STEPS / 2;
			
			seq ++;
		}
		break;
	case 14:
		if (alarm[C_ALARM] == -1) {
			dorian.hop();
			
			seq ++;
		}
		break;
	case 15:
		if (!dorian.hopping) {
			diag = scr_dialogue(fetch_diag("line2"), false);
			
			seq ++;
		}
		break;
	case 16:
		if (!instance_exists(diag)) {
			dorian.move_char(global.Directions.S, DORIAN_SPD, 32);
			
			seq ++;
		}
		break;
	case 17:
		if (dorian.distance == 0) {
			dorian.dir = global.Directions.W;
			
			diag = scr_dialogue(fetch_diag("line3"), false);
			
			seq ++;
		} else if (dorian.distance < 32) {
			oPlayer.dir = global.Directions.E;	
		}
		break;
	case 18:
		if (!instance_exists(diag)) {
			dorian.move_char(global.Directions.E, DORIAN_SPD * 2, 128 + 64);
			
			seq ++;
		}
		break;
	case 19:
		if (dorian.distance == 0) {
			scr_play_sfx(sfxDoor);
			
			instance_destroy(dorian);
			
			global.Interface.Bots.show();
			
			oPlayer.activate();
			
			end_cutscene();
		}
		break;
}