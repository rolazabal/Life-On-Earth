// Inherit the parent event
event_inherited();

fallback = true;

function initialize(recreate) {
	image_speed = 0;
	
	var state = get_state();
	
	image_index = state;
	
	if (!recreate) {
		global.Interface.Desert.new_treasure(x, y, struct_index, state_index);
	}
}	

t_index = 0;

function open() {
	var state = get_state();
	if (state) {
		scene_dialogue(global.Interface.Dialogue.get_diag(SIGNS_FILE_DIAG, "chest-opened"), noone);
		return;
	}
	set_state(true);
	image_index = !state;
	oGame.collect_treasure(t_index);
	// treasure chest cutscene
	var tres = global.Treasures[t_index];
	scene_dialogue(global.Interface.Dialogue.get_diag_replace(SIGNS_FILE_DIAG, "chest-treasure", tres.name), noone);
	scr_play_sfx(sfxPositive);
	
	if (global.DEMO && t_index = 2) {
		global.Interface.Game.alarm[1] = 1;
	}
}

function default_state() {
	return !(global.data.Progress.treasure[t_index] == 0);
}