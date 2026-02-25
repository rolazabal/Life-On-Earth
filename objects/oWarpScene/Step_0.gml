if (!active) {
	exit;
}

switch(seq) {
	case 0:
		fade_out(fade_steps);
		seq ++;
		break;
	case 1:
		if (effect_time == -1) {
			seq ++;	
		}
		break;
	case 2:
		room_goto(warp_obj.target_room);
		break;
	case 3:
		if (effect_time == -1) {
			oPlayer.activate();
			end_cutscene();
		}
		break;
}