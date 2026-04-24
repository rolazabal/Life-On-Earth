if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			scr_play_sfx(sfxDoor);
			seq ++;	
		}
		break;
	case 1:
		instance_deactivate_layer("Instances");
		global.Interface.Camera.disable_culling();
		instance_activate_object(oWarp);
		instance_activate_object(oPlayer);
		if (!instance_exists(oWarp)) {
			seq ++;
			exit;
		}
		var _x = oWarp.x + 64;
		var _y = oWarp.y;
		oPlayer.x = _x;
		oPlayer.y = _y;
		oPlayer.dir = global.Directions.W;
		seq ++;
		break;
	case 2:
		global.Interface.Camera.enable_culling();
		global.Interface.Camera.find_target();
		fade_in(fade_steps);
		seq ++;
		break;
	case 3:
		if (effect_time == -1) {
			oPlayer.activate();
			with(oEnemy) {
				activate();	
			}
			end_cutscene();
		}
		break;
}