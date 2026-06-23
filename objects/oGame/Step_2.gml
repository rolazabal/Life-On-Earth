if (global.active_cutscene == noone) {
	if (ds_priority_empty(global.cutscene_queue)) {
		// unpause effect and load stored effect timer
		if (global.active_effect != noone && global.active_effect.paused) {
			alarm[0] = global.active_effect.store;
			global.active_effect.paused = false;
		}
		// process bgm queue
		while (!ds_queue_empty(global.bgm_queue)) {
			var song = ds_queue_dequeue(global.bgm_queue);
			if (ds_queue_empty(global.bgm_queue) && !audio_is_playing(song)) {
				if (global.data.Settings.bgm) {
					audio_stop_sound(global.cur_bgm);
					global.bgm_radio = audio_play_sound(song, 2, true);
				}
				global.cur_bgm = song;
			}
		}
	} else {
		// get next cutscene
		var inst = ds_priority_delete_max(global.cutscene_queue);
		global.active_cutscene = inst;
		inst.initialize();
	}
} else {
	// pause effect and store effect timer
	if (global.active_effect != noone && !global.active_effect.paused) {
		global.active_effect.store = clamp(alarm[0], 0, global.active_effect.steps);
		global.active_effect.paused = true;
	}	
}