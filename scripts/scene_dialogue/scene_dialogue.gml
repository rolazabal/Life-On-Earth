function scene_dialogue(dialogue, target) {
	var inst = instance_create_layer(0, 0, "Persistent", oSceneDialogue);
	inst.dialogue = dialogue;
	inst.target_npc = target;
	ds_priority_add(global.cutscene_queue, inst, PRIORITY.HIGH);
}