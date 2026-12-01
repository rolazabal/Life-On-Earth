event_inherited();

function open() {
	var state = get_state();
	if (state) {
		scene_dialogue(global.Interface.Dialogue.get_diag(SIGNS_FILE_DIAG, "chest-opened"), noone);
		return;
	}
	set_state(true);
	image_index = !state;
	
	global.data.Player.max_hp ++;
	
	// chest cutscene
	scene_dialogue(global.Interface.Dialogue.get_diag(SIGNS_FILE_DIAG, "chest-hp"), noone);

	// 
	scr_play_sfx(sfxGetSword);
}

function default_state() {
	return false; // is open	
}

function initialize() {
	image_speed = 0;
	image_index = get_state();
}