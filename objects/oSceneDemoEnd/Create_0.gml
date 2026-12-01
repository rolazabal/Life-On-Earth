// Inherit the parent event
event_inherited();

priority = PRIORITY.LOW;

fade_steps = 120;
d_box = noone;

function initialize() {
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	fade_out(fade_steps);
	global.Interface.Hud.push();
	
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, 2000);	
	}
	
	active = true;
}