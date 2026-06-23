if (!active) {
	exit;	
}

if (!instance_exists(cur_menu)) {
	oPlayer.activate();
	end_cutscene();
}