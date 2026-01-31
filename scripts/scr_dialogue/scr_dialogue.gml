function scr_dialogue(dialogue) {
	inst = instance_create_layer(0, 0, "Persistent", oDialogue);
	inst.lines = dialogue;
	return inst;
}