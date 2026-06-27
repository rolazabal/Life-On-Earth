draw_set_color(c_black);

if (state == States.Attack) {
	image_index = round(attack_steps - alarm[Alarms.Action.index] / image_number);
}

draw_sprite(sprite_index, image_index, x, y);

draw_set_color(c_red);
draw_circle(target_x, target_y, 8, true);

if (state == States.Target) {
	draw_set_color(c_blue);
	draw_circle(x + 16, y + 16, radius, true);	
}