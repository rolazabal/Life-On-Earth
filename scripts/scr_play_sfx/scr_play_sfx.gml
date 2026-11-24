function scr_play_sfx(index) {
	if (!global.data.Settings.sfx) {
		return;
	}
	
	audio_play_sound(index, 0, false);
}