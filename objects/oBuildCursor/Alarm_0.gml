switch(check_key) {
	case Keys.Down:
		held = (global.v_in > 0);
		if (held) {
			move(false);	
		}
		break;
	case Keys.Up:
		held = (global.v_in < 0);
		if (held) {
			move(false);	
		}
		break;
	case Keys.Left:
		held = (global.h_in < 0);
		if (held) {
			move(true);	
		}
		break;
	case Keys.Right:
		held = (global.h_in > 0);
		if (held) {
			move(true);	
		}
		break;
	default:
		held = false;
}

if (held) {
	alarm[0] = global.held_steps;
} else {
	check_key = noone;	
}