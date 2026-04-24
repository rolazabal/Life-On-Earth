if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		fade_out(fade_steps);
		seq ++;
		break;
	case 1:
		if (alarm[0] == -1) {
			fade_in(0);
			menu = instance_create_layer(0, 0, "Persistent", oMenu);
			instance_deactivate_object(oCamera);
			instance_deactivate_layer("Instances");
			seq ++;
		}
		break;
	case 2:
		if (!instance_exists(menu)) {
			instance_activate_object(oCamera);
			instance_activate_layer("Instances");
			fade_out(0);
			seq ++;
		}
		break;
	case 3:
		fade_in(fade_steps);
		seq ++;
		break;
	case 4:
		if (effect_time == -1) {
			oPlayer.activate();
			with (oEnemy) {
				activate();	
			}
			end_cutscene();
		}
		break;
}