// Inherit the parent event
event_inherited();

diag = noone;

fade_steps = 60;

function initialize() {
	oPlayer.deactivate();
	global.Interface.Hud.push();
	fade_out(fade_steps);
	active = true;
}

function play_bgm(bgm) {
	if (!global.data.Settings.bgm) {
		return;	
	}
	
	if (audio_is_playing(global.cur_bgm)) {
		audio_stop_sound(global.cur_bgm);
		scr_play_bgm(global.cur_bgm);
	}
	
	audio_play_sound(bgm, 0, true);
}