function scr_bot_activity(index, isActive) {
	if (global.data.Progress.bad_end) {
		return;	
	}
	
	global.Interface.Bots.set_state(index, isActive);
}