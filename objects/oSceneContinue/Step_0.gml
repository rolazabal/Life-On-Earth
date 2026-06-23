if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time < 0) {
			if (global.data.Progress.arrival) {
				room_goto(rTown);
			} else {
				room_goto(rLanding);	
			}
			fade_in(fade_steps);
			seq ++;
		}
		break;
	case 1:
		if (effect_time < 0) {
			global.Interface.Hud.pull();
			oPlayer.activate();
			end_cutscene();
		}
		break;
}