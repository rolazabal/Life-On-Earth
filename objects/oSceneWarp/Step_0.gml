if (!active) {
	exit;
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			seq ++;	
		}
		break;
	case 1:
		room_goto(warp_obj.target_room);
		break;
	case 2:
		if (effect_time == -1) {
			reac(unwanted);
			
			end_cutscene();
		}
		break;
}