function scene_chest(item) {
	var inst = instance_create_layer(0, 0, "Persistent", oSceneChest);
	inst.item = item;
	ds_priority_add(global.cutscene_queue, inst, PRIORITY.HIGH);
}