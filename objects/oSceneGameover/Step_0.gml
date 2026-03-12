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
		instance_deactivate_layer("Instances");
		d_box = scr_dialogue([["Gameover!^ Press the {yC key} to restart.", 1, 0]], false);
		seq ++;
		break;
	case 2:
		if (!instance_exists(d_box)) {
			// change rooms?
			seq ++;
		}
		break;
	case 3:
		game_restart();
		break;
}