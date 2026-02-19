switch(seq) {
	case 0:
		fade_out(60);
		seq ++;
		break;
	case 1:
		if (effect_time == -1) {
			seq ++;	
		}
		break;
	case 2:
		diag1 = scr_dialogue([["This is a cutscene.", 1, 0], ["There was a war...", 1, 0]]);
		seq ++;
		break;
	case 3:
		if (!instance_exists(diag1)) {
			fade_in(60);
			seq ++;
		}
		break;
	case 4:
		img1 = new_overlay(sPlayerAttack, 0, 100, 100, 1);
		diag1 = scr_dialogue([["This guy (you) were presumed dead by the victor of the war.", 1, 0]]);
		seq ++;
		break;
	case 5:
		if (!instance_exists(diag1) && effect_time == -1) {
			overlays[img1].alpha = 0;
			seq ++;	
		}
		break;
	case 6:
		oPlayer.activate();
		event_inherited();
		break;
}