function scr_choice(x1, y1, x2, y2, choices) {
	var inst = instance_create_layer(0, 0, "Persistent", oChoicebox);
	inst.choices = choices;
	inst.x1 = x1;
	inst.y1 = y1;
	inst.x2 = x2;
	inst.y2 = y2;
	inst.initialize();
	return inst;
}