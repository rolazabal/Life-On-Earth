if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (alarm[0] < 0) {
			fade_in(0);
			menu = instance_create_layer(0, 0, "Persistent", oTradePanel);
			configure_panel();
			instance_deactivate_layer("Instances");
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(menu)) {
			instance_activate_layer("Instances");
			fade_out(0);
			seq ++;
			exit;
		}
		// menu code goes here
		
		break;
	case 2:
		fade_in(fade_steps);
		seq ++;
		break;
	case 3:
		if (effect_time < 0) {
			oPlayer.activate();
			
			reac(unwanted);
			
			end_cutscene();
		}
		break;
}