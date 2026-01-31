while (!ds_queue_empty(basura)) {
	inst = ds_queue_dequeue(basura);
	instance_destroy(inst);
}