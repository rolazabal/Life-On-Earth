switch(seq) {
	case 0:
		if (!instance_exists(diag)) {
			oPlayer.activate();
			if (global.target_npc != noone) {
				global.target_npc.activate();	
			}
			global.target_npc = noone;
			event_inherited();
		}
		break;
}