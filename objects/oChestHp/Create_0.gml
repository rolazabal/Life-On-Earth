event_inherited();

function open() {
	var state = get_state();
	if (state) {
		scene_dialogue([["It's an empty chest...", 2, 2]], noone);
		return;
	}
	set_state(true);
	image_index = !state;
	
	global.data.Player.max_hp ++;
	
	// chest cutscene
	scene_dialogue([["Inside was an energy bar!", 2, 0]], noone);
}

function default_state() {
	return false; // is open	
}

function initialize() {
	image_speed = 0;
	image_index = get_state();
}