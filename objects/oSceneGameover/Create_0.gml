// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;
d_box = noone;

function initialize() {
	oPlayer.deactivate();
	oPlayer.anim_state = oPlayer.AnimStates.HURT;
	
	fade_out(fade_steps);
	global.Interface.Hud.push();
	
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, fade_steps * 60);	
	}
	
	active = true;
}