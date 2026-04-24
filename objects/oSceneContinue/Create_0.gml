// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;

function initialize() {
	fade_out(fade_steps);
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, fade_steps * 40);	
	}
	global.Interface.Hud.hide();
	active = true;
}