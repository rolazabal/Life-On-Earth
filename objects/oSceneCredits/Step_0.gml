if (!active) {
	exit;
}

switch(seq) {
	case 0:
		if (effect_time < 0) {
			seq ++;	
		}
		break;
	case 1:
		room_goto(rCredits);
		break;
	case 2:
		if (effect_time < 0) {
			end_cutscene();
		}
		break;
}