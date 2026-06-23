if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			scr_play_sfx(sfxPickup);
			diag = scr_dialogue(text2, false);
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(diag)) {
			scr_play_sfx(sfxPickup);
			diag = scr_dialogue(text3, false);
			seq ++;
			
			scr_save_game();
		}
		break;
	case 2:
		if (!instance_exists(diag)) {
			oPlayer.activate();
			end_cutscene();
		}
		break;
}