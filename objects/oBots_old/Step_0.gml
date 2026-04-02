if (show_bots && room == rTown && global.active_cutscene == noone) {
	while(!ds_queue_empty(activity_queue)) {
		var update = ds_queue_dequeue(activity_queue);
		show_debug_message(string(update.entry) + " " + string(update.active));
		update_instance(update);
	}
}
		/*
		var i = 0;
		while (i < len) {
			var inst = instances[i];
			if (inst.bot == obj.bot) {
				break;	
			}
			i ++;
		}
		updates[i] = obj;
	}
	// update bots
	for (var i = 0; i < len; i ++) {
		if (updates[i] != 0) {
			update_instance(updates[i]);
		}
	}
}
*/