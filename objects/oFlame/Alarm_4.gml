active = !active;
//clockwise = !clockwise;

if (!active) {
	for (var i = 0; i < array_length(rows); i ++) {
		alarm[i] = flame_delay;
	}
	audio_stop_sound(radio);
} else if (global.data.Settings.sfx) {
	//radio = audio_play_sound(sfxFlamethrower, 2, true);
}

alarm[4] = cycle_steps;