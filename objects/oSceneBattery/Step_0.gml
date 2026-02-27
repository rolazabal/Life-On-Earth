if (!active) {
	exit;	
}

if (global.a_press) {
	// hacky solution to requeuing problem
	global.a_press = false;
	oPlayer.activate();
	end_cutscene();
}