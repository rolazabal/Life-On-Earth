if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			instance_deactivate_layer("Instances");
			d_box = scr_dialogue([["The demo has ended.^ Thanks for playing!", 2, 2]], false);
			
			seq ++;	
		}
		break;
	case 1:
		if (!instance_exists(d_box)) {
			// change rooms?
			seq ++;
		}
		break;
	case 2:
		game_restart();
		break;
}