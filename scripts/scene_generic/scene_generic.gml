function scene_generic(scene_obj){
	var inst = instance_create_layer(0, 0, "Persistent", scene_obj);
	ds_priority_add(global.cutscene_queue, inst, inst.priority);
	return inst;
}