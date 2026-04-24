if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(d_box)) {
			
			scr_play_sfx(sfxPickup);
			
			oPlayer.activate();
			
			with (oEnemy) {
				activate();	
			}
			
			end_cutscene();
			
		}
}