function scene_warp(warp_obj){
	var inst = instance_create_layer(0, 0, "Persistent", oWarpScene);
	inst.warp_obj = warp_obj;
	ds_priority_add(global.cutscene_queue, inst, PRIORITY.HIGH);
}