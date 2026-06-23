if (!active) {
	exit;	
}

if (!instance_exists(d_box)) {
	file_delete(SAVE_FILE);
	file_delete(DESERT_FILE);
	
	game_restart();
}