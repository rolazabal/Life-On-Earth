if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(d_box)) {
			
			scr_play_sfx(sfxPickup);
			
			reac(global.SCENE_UNWANTED_OBJECTS);
			
			end_cutscene();
			
		}
}