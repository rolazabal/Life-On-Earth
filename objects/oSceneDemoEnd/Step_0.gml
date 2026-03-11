if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time < 0) {
			var lines;
			// check for treasure
			if (global.data.Progress.treasure1_collected) {
				lines = [["Awesome!^ Your rank has been elevated to ^{yexpert treasure hunter}!^ Thanks for playing.", 2, 0]];
			} else {
				lines = [["Times up!^ Keep trying for the treasure,^ you were so close!", 2, 0]];
			}
			diag = scr_dialogue(lines, false);
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(diag)) {
			game_restart();
		}
		break;
}