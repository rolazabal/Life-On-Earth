function scr_dialogue(dialogue) {
	var inst = instance_create_layer(0, 0, "Persistent", oDialogue);
	inst.lines = dialogue;
	return inst;
}