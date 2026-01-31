switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			oPlayer.activate();
			event_inherited();
		}
		break;
}