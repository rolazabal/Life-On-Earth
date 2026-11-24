draw_set_color(c_black);

var x_off = 0;
var y_off = 0;

if (state == States.Attack) {
	image_index = floor(attack_img);
	
	if (alarm[Alarms.Attack] < 7) {
		attack_img = alarm[Alarms.Attack];	
	} else if (attack_img < 5) {
		attack_img += .5;	
	} else if (attack_img < 6) {
		attack_img ++;
	} else {
		attack_img = 5;	
	}
	
	if (was_hit) {
		x_off = random_range(-1, 1);
		y_off = random_range(-1, 1);
	}
}

draw_sprite(sprite_index, image_index, x + x_off, y + y_off);

scr_draw_hp_bar(x, y, spr_width, 2);

if (!global.debug) {
	exit;	
}

draw_set_color(c_red);
draw_circle(target_x, target_y, 8, true);

if (state == States.Target) {
	draw_set_color(c_blue);
	draw_circle(x + 16, y + 16, radius, true);	
}

if (state == States.Attack) {
	draw_set_color(c_red);
	draw_rectangle(x, y, x + 32, y + 32,  true);	
}
