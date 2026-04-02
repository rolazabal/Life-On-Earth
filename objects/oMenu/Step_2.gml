while (!ds_queue_empty(basura)) {
	var inst = ds_queue_dequeue(basura);
	instance_destroy(inst);
}

if (killed) {
	instance_destroy();	
}