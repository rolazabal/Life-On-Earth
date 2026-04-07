if (global.active_cutscene == noone) {
	if (ds_priority_empty(global.cutscene_queue)) {
		// process bgm queue
		while (!ds_queue_empty(global.bgm_queue)) {
			var song = ds_queue_dequeue(global.bgm_queue);
			if (ds_queue_empty(global.bgm_queue) && !audio_is_playing(song)) {
				if (global.data.Settings.bgm) {
					audio_stop_sound(global.cur_bgm);
					audio_play_sound(song, 2, true);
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
}