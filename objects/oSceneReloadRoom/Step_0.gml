if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time < 0) {
			room_restart();
		}
		break;
	case 1:
		if (effect_time < 0) {
			reac(global.SCENE_UNWANTED_OBJECTS);
			
			end_cutscene();
		}
		break;
}