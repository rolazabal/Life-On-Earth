function scr_play_sfx(index) {
	if (global.data.Settings.sfx) {
		audio_play_sound(index, 0, false);
	}
}