if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			diag = scr_dialogue([["You will have just {r30 seconds} to find it.", 2, 0], ["Remember!^ Swing your sword with the the {yZ key} and use the {yC key} to interact with your surroundings.^ Good luck!", 2, 0]], false);
			global.Interface.Hud.pull();
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(diag)) {
			fade_in(fade_steps);	
			seq ++;
		}
		break;
	case 2:
		if (effect_time < 0) {
			global.Interface.Hud.start_timer();
			oPlayer.activate();
			instance_activate_object(oEnemy);
			end_cutscene();
		}
		break;
}