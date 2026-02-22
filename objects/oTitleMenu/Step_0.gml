switch(state) {
	case States.Reset:
	
		break;
	default:
		if (global.a_press) {
			oClock.start_time_session();
			room_goto_next();	
		}
}