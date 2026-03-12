if (!active) {
	exit;	
}

switch(seq) {
	case 0:
		if (effect_time < 0) {
			var lines;
			// check for treasure
			if (global.data.Progress.treasure1_collected) {
				play_bgm(bgmWin);
				lines = [["Great work!^ Your rank has been elevated to ^{yexpert treasure hunter}!", 2, 0], ["Thank you for playing!", 2, 0]];
			} else {
				lines = [["Times up!^ Keep trying for the treasure,^ you were so close!", 2, 0]];
			}
			diag = scr_dialogue(lines, false);
			seq ++;
		}
		break;
	case 1:
		if (!instance_exists(diag)) {
			if (global.data.Progress.treasure1_collected) {
				exit;
			}
			game_restart();
		}
		break;
}