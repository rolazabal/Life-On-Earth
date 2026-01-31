function scr_play_ambience(index) {
	if (global.data.Settings.bgm) {
		audio_play_sound(index, 1, true);
	}
}