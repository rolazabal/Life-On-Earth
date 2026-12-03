if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (alarm[C_ALARM] == -1) {
			seq ++;
		
			alarm[C_ALARM] = WAIT_STEPS;
			
			overlays[splash].alpha = 1;
			
			exit;
		}
		// fade
		overlays[splash].alpha = (fade_steps - alarm[C_ALARM]) / fade_steps;
		break;
	case 1:
		if (alarm[C_ALARM] == -1) {
			seq ++;
			
			alarm[C_ALARM] = fade_steps;
			
			exit;
		}
		
		if (global.a_press) {
			alarm[C_ALARM] = 1;	
		}
		break;
	case 2:
		if (alarm[C_ALARM] == -1) {
			overlays[splash].alpha = 0;
			
			end_cutscene();
			
			room_goto_next();
		}
		// fade code
		overlays[splash].alpha = alarm[C_ALARM] / fade_steps;
		break;
}