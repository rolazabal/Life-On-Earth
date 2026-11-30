// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

FILE_DIAG = "SCENE_GAMEOVER";

fade_steps = 60;
d_box = noone;

function initialize() {
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	oPlayer.anim_state = oPlayer.AnimStates.HURT;
	
	fade_out(fade_steps);
	global.Interface.Hud.push();
	
	if (global.bgm_radio != noone) {
		audio_sound_gain(global.bgm_radio, 0, fade_steps * 60);	
	}
	
	active = true;
}