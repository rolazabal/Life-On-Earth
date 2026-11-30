if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(d_box)) {
			if (target_npc != noone) {
				target_npc.activate();	
			}
			
			reac(global.SCENE_UNWANTED_OBJECTS);
			
			end_cutscene();
		}
}