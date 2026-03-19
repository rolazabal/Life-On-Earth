if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			diag = scr_dialogue([["Move using the {yarrow keys},^ swing your sword with the the {yZ key},^ run with the {yX key},^ and use the {yC key} to interact with your surroundings.^ Good luck!", 2, 0]], false);
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(diag)) {
			global.Interface.Hud.pull();
			fade_in(fade_steps);	
			seq ++;
		}
		break;
	case 2:
		if (effect_time < 0) {
			oPlayer.activate();
			instance_activate_object(oEnemy);
			end_cutscene();
		}
		break;
}