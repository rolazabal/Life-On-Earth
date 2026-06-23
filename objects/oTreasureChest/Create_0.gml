// Inherit the parent event
event_inherited();

t_index = 0;

function open() {
	var state = get_state();
	if (state) {
		scene_dialogue([["It's an empty chest...", 2, 2]], noone);
		return;
	}
	set_state(true);
	image_index = !state;
	oGame.collect_treasure(t_index);
	// treasure chest cutscene
	var treasure = global.Treasures[t_index];
	scene_dialogue([["You found the {y" + treasure.name + "}!", 2, 0]], noone);
	scr_play_sfx(sfxPositive);
}