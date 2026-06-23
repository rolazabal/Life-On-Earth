function scr_play_bgm(index) {
	ds_queue_enqueue(global.bgm_queue, index);
}