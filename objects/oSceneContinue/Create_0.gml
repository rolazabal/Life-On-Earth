// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;

TOWN_X = 544;
TOWN_Y = 288 - 32;
HQ_X = 128;
HQ_Y = 64;

function initialize() {
	fade_out(0);
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, fade_steps * 40);	
	}
	global.Interface.Hud.hide();
	active = true;
}