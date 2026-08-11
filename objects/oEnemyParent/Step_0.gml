if (!active) {
	exit;	
}

switch(state) {
	case STATES.IDLE:
	
		break;
	case STATES.KB:
		if (alarm[ALARMS.KB.index] == -1) {
			state = STATES.IDLE;
			
			exit;
		}
		
		apply_spd(KB_SPD);
		break;
}