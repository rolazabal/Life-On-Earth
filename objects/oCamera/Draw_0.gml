while(!ds_priority_empty(render_queue)) {
	var inst = ds_priority_delete_min(render_queue);
	
	with (inst) {
		event_perform(ev_draw, 0);
	}
}