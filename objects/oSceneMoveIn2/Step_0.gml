if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time < 0) {
			global.Interface.Hud.hide();
			
			// hide bots
			global.Interface.Bots.hide();
			
			// spawn bot dummy
			dummy = instance_create_layer(START_X, START_Y, "Instances", oCharMovement);
			dummy.become(BOT_NAME);
			dummy.dir = global.Directions.N;
			
			// camera
			global.Interface.Camera.set_target(noone);
			global.Interface.Camera.x = START_X + sprite_get_width(dummy.sprite_index) / 2;
			global.Interface.Camera.y = TARGET_Y_1;

			fade_in(FADE_STEPS);
			
			seq ++;
		}
		break;
	case 1:
		if (effect_time == -1) {
			dummy.move_char(global.Directions.N, dummy.patt.spd, START_Y - TARGET_Y_1);
			
			seq ++;
		}
		break;
	case 2:
		if (dummy.distance == 0) {
			global.Interface.Camera.set_target(dummy);
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 3:
		if (alarm[C_ALARM] == -1) {
			dummy.hop();
			
			seq ++;
		}
		break;
	case 4:
		if (!dummy.hopping) {
			dummy.move_char(global.Directions.N, dummy.patt.spd, TARGET_Y_1 - TARGET_Y_2);
			
			seq ++;
		}
		break;
	case 5:
		if (dummy.distance == 0) {
			dummy.dir = global.Directions.W;
			
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 6:
		if (alarm[C_ALARM] == -1) {
			// move player
			oPlayer.x = START_X;
			oPlayer.y = TARGET_Y_2 - PLAYER_Y_OFF_1;
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			oPlayer.dir = global.Directions.S;
			
			dummy.dir = global.Directions.E;
			
			seq ++;
		}
		break;
	case 7:
		oPlayer.apply_spd(oPlayer.Speeds.Walk, global.Directions.S);
	
		if (oPlayer.y >= TARGET_Y_2 - PLAYER_Y_OFF_2) {
			oPlayer.y = TARGET_Y_2 - PLAYER_Y_OFF_2;
			oPlayer.anim_state = oPlayer.AnimStates.IDLE;
			
			dummy.dir = global.Directions.N;
			
			//diag = scr_dialogue(DIAG, false);
			alarm[C_ALARM] = WAIT_STEPS;
			
			seq ++;
		}
		break;
	case 8:
		if (alarm[C_ALARM] == -1) {
			diag = scr_dialogue(DIAG, false);
			
			seq ++;
		}
		break;
	case 9:
		if (!instance_exists(diag)) {
			fade_out(FADE_STEPS);
			
			seq ++;
		}
		break;
	case 10:
		if (effect_time == -1) {
			instance_destroy(dummy);
			
			global.Interface.Camera.set_target(oPlayer);
			global.Interface.Camera.find_target();
			
			global.Interface.Bots.show();
			
			global.Interface.Hud.pull();
			
			fade_in(FADE_STEPS);
			
			seq ++;
		}
		break;
	case 11:
		if (effect_time == -1) {
			
			oPlayer.activate();
			
			end_cutscene();
		}
		break;
}