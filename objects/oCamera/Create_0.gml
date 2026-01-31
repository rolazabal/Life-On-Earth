adv = 0.35;

function update_pos(inst) {
	x = lerp(x, inst.x, adv);
	y = lerp(y, inst.y, adv);
}