if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(d_box)) {
			oPlayer.activate();
			
			if (target_npc != noone) {
				target_npc.activate();	
			}
			
			with (oSentry) {
				activate();	
			}
			
			end_cutscene();
		}
}