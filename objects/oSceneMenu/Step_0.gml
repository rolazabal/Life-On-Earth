if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (alarm[0] == -1) {
			fade_in(0);
			global.Interface.Hud.set_opaque(true);
			menu = instance_create_layer(0, 0, "Persistent", oMenu);
			//instance_deactivate_object(global.Interface.Camera);
			instance_deactivate_layer("Instances");
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(menu)) {
			//instance_activate_object(global.Interface.Camera);
			instance_activate_layer("Instances");
			global.Interface.Hud.set_opaque(false);
			fade_out(0);
			seq ++;
		}
		break;
	case 2:
		fade_in(fade_steps);
		seq ++;
		break;
	case 3:
		if (effect_time == -1) {
			oPlayer.activate();
			
			reac(unwanted);
			
			end_cutscene();
		}
		break;
}