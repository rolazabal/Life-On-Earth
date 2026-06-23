function scr_play_ambience(index) {
	audio_stop_sound(global.cur_amb);
	if (global.data.Settings.sfx) {
		audio_play_sound(index, 1, true);
	}
	global.cur_amb = index;
}