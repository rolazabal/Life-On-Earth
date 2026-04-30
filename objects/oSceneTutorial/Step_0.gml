if (!active) {
	exit;
}

switch(seq) {
	case 0:
		if (oPlayer.y > 832) {
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			oPlayer.apply_spd(player_speed, global.Directions.N);
			exit;
		}
		oPlayer.anim_state = oPlayer.AnimStates.IDLE;
		diag = scr_dialogue(
			[
				["Welcome to our cluster!^ We are a group of robots,^ like yourself,^ who look after eachother.", 2, 0],
				["I won't lie,^ its not easy to survive in this hostile world,^ even with eachother's help.", 2, 0]
			], false
		);
		seq ++;	
		break;
	case 1:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.N, player_speed, 128);
			seq ++;
		}
		break;
	case 2:
		if (oPlayer.y > 704) {
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			oPlayer.apply_spd(player_speed, global.Directions.N);
			exit;
		}
		oPlayer.anim_state = oPlayer.AnimStates.IDLE;
		skipp.dir = global.Directions.S;
		diag = scr_dialogue(
			[
				["But,^ I assure you,^ it's better here than being alone out there!", 2, 0]
			], false
		);
		seq ++;
		break;
	case 3:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.E, player_speed, 256);
			seq ++;	
		}
		break;
	case 4:
		if (oPlayer.y > 656) {
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			oPlayer.apply_spd(player_speed, global.Directions.N);
			exit;	
		}
		oPlayer.dir = global.Directions.E;
		seq ++;
		break;
	case 5:
		if (oPlayer.x < 480) {
			oPlayer.apply_spd(player_speed, global.Directions.E);
			exit;
		}
		oPlayer.anim_state = oPlayer.AnimStates.IDLE;
		skipp.dir = global.Directions.W;
		diag = scr_dialogue(
			[
				["You may have noticed those {ysolar panels} over there.^ {yDorian} built them to charge our battery.", 2, 0],
				["Those panels wear out over time and according to Dorian,^ we would need materials from the desert to repair them...", 2, 0]
			], false
		);
		seq ++;
		break;
	case 6:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.N, player_speed, 128);
			seq ++;
		}
		break;
	case 7:
		if (oPlayer.x < 528) {
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			oPlayer.apply_spd(player_speed, global.Directions.E);
			exit;
		}
		oPlayer.dir = global.Directions.N;
		seq ++;
		break;
	case 8:
		if (oPlayer.y > 576) {
			oPlayer.apply_spd(player_speed, global.Directions.N);
			exit;
		}
		oPlayer.anim_state = oPlayer.AnimStates.IDLE;
		skipp.dir = global.Directions.E;
		diag = scr_dialogue(
			[
				["Oh,^ sorry,^ Dorian is the resident tinkerer.^ They're holed up in that {yworkshop} most of the time.", 2, 0],
			], false
		);
		seq ++;
	case 9:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.N, player_speed, 112);
			seq ++;
		}
		break;
	case 10:
		if (oPlayer.y > 464) {
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			oPlayer.apply_spd(player_speed, global.Directions.N);
			exit;
		}
		oPlayer.anim_state = oPlayer.AnimStates.IDLE;
		skipp.dir = global.Directions.S;
		diag = scr_dialogue(
			[
				["I can handle some rough terrain,^ but I don't have any arms to pick things up with!", 2, 2],
				["Yeah,^ as the...^ sole member of the treasurehunter's guild it's...", 2, 0]
			], false
		);
		seq ++;
		break;
	case 11:
		if (!instance_exists(diag)) {
			diag = scr_dialogue([["Hey!!^^", 3, 2]], true);
			seq ++;
		}
		break;
	case 12:
		if (!instance_exists(diag)) {
			diag = scr_dialogue([
				["You seem well equipped for that kind of thing!^ With your arms and ^legs ^and all...^ You could really help us out,^ I mean.", 2, 0],
				["Anyway, I'll let you get acquainted now.^ I'll be in our--^I mean--^my {yheadquarters}!", 2, 0]
			], false);
			seq ++;
		}
		break;
	case 13:
		if (!instance_exists(diag)) {
			skipp.move_char(global.Directions.N, player_speed * 2, 112);	
			seq ++;
		}
		break;
	case 14:
		if (skipp.distance == 0) {
			scr_play_sfx(sfxDoor);
			instance_destroy(skipp);
			oPlayer.controllable = true;
			global.Interface.Bots.show();
			end_cutscene();
		}
		break;
}