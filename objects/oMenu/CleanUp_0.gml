while (!ds_queue_empty(basura)) {
	var inst = ds_queue_dequeue(basura);
	instance_destroy(inst);
}

ds_queue_destroy(basura);