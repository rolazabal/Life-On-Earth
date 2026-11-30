if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			fade_out(fade_steps);
			
			seq ++;
		}
		break;
	case 1:
		if (alarm[0] < 0) {
			fade_in(0);
			menu = instance_create_layer(0, 0, "Persistent", oTradePanel);
			configure_panel();
			instance_deactivate_layer("Instances");
			seq ++;
		}
		break;
	case 2:
		if (!instance_exists(menu)) {
			instance_activate_layer("Instances");
			
			fade_in(fade_steps);
			
			seq ++;
			exit;
		}
		break;
	case 3:
		if (effect_time < 0) {
			diag = scr_dialogue(fetch_diag("bye"), false);
		}
		break;
	case 4:
		if (!instance_exists(diag)) {
			reac(global.SCENE_UNWANTED_OBJECTS);
			
			end_cutscene();	
		}
		break;
}