if (!active) {
	exit;
}

switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			seq ++;	
		}
		break;
	case 1:
		if (oPlayer.x > 880) {
			oPlayer.anim_state = oPlayer.AnimStates.WALK;
			oPlayer.dir = global.Directions.W;
			oPlayer.apply_spd(player_speed, global.Directions.W);
			exit;
		}
		oPlayer.controllable = true;
		end_cutscene();
		break;
}