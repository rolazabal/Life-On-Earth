if (!show_bots || global.active_cutscene != noone || room != rTown) {
	exit;
}

var check = false;

while(!ds_queue_empty(move_in_queue)) {
	check = true;
	var names = ds_queue_dequeue(move_in_queue);
	var new_bots = [];
	// make sure these bots are alive
	var len = array_length(names);
	for (var i = 0; i < len; i ++) {
		var index = get_index(global.data.Cluster.grave, names[i]);
		if (index != -1) {
			continue;	
		}
		array_push(new_bots, names[i]);
	}
	len = array_length(new_bots);
	if (len < 1) {
		continue;	
	}
	// queue the cutscene
	var inst = instance_create_layer(0, 0, "Persistent", oSceneMoveIn);
	inst.bots = new_bots;
	inst.bot_len = len;
	inst.x_pos = inst.x_positions[len - 1];
	ds_priority_add(global.cutscene_queue, inst, inst.priority);
}

if (check) {
	exit;	
}

process_updates();