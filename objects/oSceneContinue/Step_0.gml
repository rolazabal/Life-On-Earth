if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time == -1) {
			if (global.data.Progress.has_sword) {
				room_goto(rTown);
			} else {
				room_goto(rHQ);	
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