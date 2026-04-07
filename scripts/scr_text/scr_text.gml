function scr_text(x1, y1, x2, y2, spd, text, effect, isSilent) {
	var inst = instance_create_layer(x1, y1, "Persistent", oTextbox);
	inst.h_lim = x2;
	inst.v_lim = y2;
	inst.input = text;
	inst.base_spd = spd;
	inst.effect = effect;
	inst.silent = isSilent;
	return inst;
}