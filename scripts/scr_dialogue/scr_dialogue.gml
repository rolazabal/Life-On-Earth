function scr_dialogue(text_arr, auto){
	var inst = instance_create_layer(0, 0, "Persistent", oDialogue);
	inst.auto = auto;
	inst.initialize(text_arr);
	return inst;
}