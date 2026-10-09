if (!active) {
	exit;	
}

if (global.start_press && seq < 8) {
	//seq = 8;
}

switch(seq) {
	case 0:
		if (alarm[2] < 0) {
			alarm[2] = fade_steps * 2; // globe
			fade_out(0);
			seq ++;	
		} else {
			overlays[frame1].alpha = (fade_steps - alarm[2]) / fade_steps;	
		}
		break;
	case 1:
		if (alarm[2] < 0) {
			alarm[2] = fade_steps * 2;
			frame2 = new_overlay(sFrames, 1, 0, 0, 1, 0);
			seq ++;	
		}
		break;
	case 2:
		if (alarm[2] < 0) {
			alarm[2] = fade_steps * 2; // stage1
			seq ++;
		} else {
			overlays[frame2].alpha = (fade_steps - alarm[2]) / fade_steps;	
		}
		break;
	case 3:
		if (alarm[2] < 0) {
			overlays[frame1].img = 2;
			alarm[2] = fade_steps;
			seq ++;
		}
		break;
	case 4:
		if (alarm[2] < 0) {
			alarm[2] = fade_steps * 2; // stage 2
			seq ++;
		} else {
			overlays[frame2].alpha = alarm[2] / fade_steps;
		}
		break;
	case 5:
		if (alarm[2] < 0) {
			overlays[frame1].img = 3;
			alarm[2] = fade_steps * 2; // closed
			seq ++;
		}
		break;
	case 6:
		if (alarm[2] < 0) {
			overlays[frame2].img = 4;
			alarm[2] = fade_steps;
			seq ++;
		}
		break;
	case 7:
		if (alarm[2] < 0) {
			alarm[2] = fade_steps;
			seq ++;
		} else {
			overlays[frame2].alpha = (fade_steps - alarm[2]) / fade_steps;	
		}
		break;
	case 8:
		if (alarm[2] < 0) {
			overlays[frame1].alpha = 0;
			alarm[2] = fade_steps * 2;
			if (global.bgm_radio != noone) {
				audio_sound_gain(global.bgm_radio, 0, fade_steps * 60);	
			}
			seq ++;
		}
		break;
	case 9:
		if (alarm[2] < 0) {
			diag = scr_dialogue([["{g...^ booting...^", 2, 0]], false)
			seq ++;
		} else {
			overlays[frame2].alpha = alarm[2] / fade_steps;
		}
		break;
	case 10:
		if (!instance_exists(diag)) {
			//global.Interface.Hud.pull();
			global.cur_bgm = -1;
			room_goto(rLanding);
			seq ++;
		}
		break;
	case 11:
		fade_in(fade_steps * 3);
		seq ++;
		break;
	case 12:
		if (effect_time < 0) {
			skipp.move_char(global.Directions.N, 48, 16);
			seq ++;	
		}
		break;
	case 13:
		if (skipp.distance == 0) {
			skipp.dir = global.Directions.S;
			diag = scr_dialogue([["Oh hey,^ you're awake!", 2, 0]], false);
			seq ++;
		}
		break;
	case 14:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.S, 16, 16);
			seq ++;
		}
		break;
	case 15:
		if (skipp.distance == 0) {
			alarm[2] = fade_steps;
			skipp.dir = global.Directions.E;
			seq ++;
		}
		break;
	case 16:
		if (alarm[2] < 0) {
			skipp.dir = global.Directions.S;
			diag = scr_dialogue([
				["My name is Skipp,^ what's your name?", 2, 0],
				[".^.^.^^ You don't know?^ That's okay.", 2, 0],
				["Are you lost?^ Low on energy?^ It's not safe for you to be out here.", 2, 0],
				["Follow me to the {ycluster} and I'll show you around!", 2, 2]
			], false);
			seq ++;
		}
		break;
	case 17:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.N, 32, 196);
			seq ++;
		}
		break;
	case 18:
		if (skipp.distance == 0) {
			instance_destroy(skipp);
			oPlayer.activate();
			global.Interface.Hud.pull();
			end_cutscene();
		}
		break;
}