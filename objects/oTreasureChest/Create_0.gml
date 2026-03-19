// Inherit the parent event
event_inherited();

prog = global.data.Progress;

function open() {
	var state = get_state();
	if (state) {
		scene_dialogue([["It's an empty chest...", 2, 2]], noone);
		return;
	}
	set_state(true);
	image_index = !state;
	// progress variables
	prog.treasure1_collected = true;
	prog.treasure1_struct = false;
	// treasure chest cutscene
	scene_dialogue([["You found the {ywonderful treasure} inside!", 2, 0]], noone);
	scr_play_sfx(sfxPositive);
}