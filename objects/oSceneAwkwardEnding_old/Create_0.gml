// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

dialogue = [
	["...^ So...^ this is awkward...^", 2, 0],
	["Everyone sort of...^ died while you were gone.", 2, 0],
	["You should start from the beginning.^ Here,^ I'll help you.", 2, 0]
];

d_box = noone;

fade_steps = 60;

function initialize() {
	fade_out(0);
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, fade_steps * 40);	
	}
	global.Interface.Hud.hide();
	d_box = scr_dialogue(dialogue, false)
	active = true;
}