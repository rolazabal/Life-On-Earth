if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			d_box = scr_dialogue([[".^.^.^^ ^8^ ^d^a^y^s^ ^l^a^t^e^r^.^.^.^^^^^^^^^^", 1, 0]], true);
			
			seq ++;	
		}
		break;
	case 1:
		if (!instance_exists(d_box)) {
			if (cur_room != rTown) {
				room_goto(rTown);	
			}
			
			seq ++;
		}
		break;
	case 2:
		if (cur_room == rTown) {
			seq ++;
		}
		break;
	case 3:
		do_timeskip();
		
		fade_in(fade_steps);
		
		seq ++;
		break;
	case 4:
		if (effect_time == round(fade_steps / 2)) {
			if (global.bgm_radio != noone) {
				audio_sound_gain(global.bgm_radio, 0, 1000);	
			}
		} else if (effect_time == -1) {
			reac(global.SCENE_UNWANTED_OBJECTS);
			
			global.Interface.Hud.pull();
			
			global.Interface.Game.alarm[1] = global.DEMO_TIMER_2;
			
			end_cutscene();	
		}
}