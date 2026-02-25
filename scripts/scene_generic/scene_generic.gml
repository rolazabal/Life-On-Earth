function scene_generic(scene_obj, priority){
	var inst = instance_create_layer(0, 0, "Persistent", scene_obj);
	ds_priority_add(global.cutscene_queue, inst, priority);
}