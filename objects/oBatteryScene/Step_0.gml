if (global.a_press) {
	// hacky solution to requeuing problem
	global.a_press = false;
	oPlayer.activate();
	event_inherited();
}