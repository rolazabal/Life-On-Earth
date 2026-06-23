function scr_text(x1, y1, x2, y2, text, spd, effect, isSilent, isControllable) {
	var inst = instance_create_layer(x1, y1, "Persistent", oTextbox);
	inst.h_lim = x2;
	inst.v_lim = y2;
	inst.initialize(text, spd, effect, isSilent, isControllable);
	return inst;
}