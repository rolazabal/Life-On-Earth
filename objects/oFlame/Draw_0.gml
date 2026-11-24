var x_off = 0;
var y_off = 0;

if (state == States.kb) {
	x_off = random_range(-1, 1);
	y_off = random_range(-1, 1);
}

var img = round(((rows[row_len - 1].dir % 90) / 90) * ANIM_FRAMES);

if (!clockwise) {
	img = ANIM_FRAMES - img;
}

draw_sprite(sFlamethrower, img, x + x_off, y + y_off);

for (var i = 0; i < row_len; i ++) {
	var c_x = x + 16;
	var c_y = y + 16;
	
	var cur = rows[i];

	for (var j = 0; j < cur.n_flames; j++) {
		var length = (radius / flame_len) * (j + 1);
		
		var f_x = c_x + lengthdir_x(length, cur.dir);
		var f_y = c_y + lengthdir_y(length, cur.dir);
		
		draw_sprite(sFlame, cur.dir + j, f_x - sprite_get_width(sFlame) / 2, f_y - sprite_get_height(sFlame));
	}

	if (!global.debug) {
		continue;	
	}
	
	var x2 = c_x + lengthdir_x(radius, cur.dir);
	var y2 = c_y + lengthdir_y(radius, cur.dir);
	
	draw_set_color(c_red);
	draw_line(c_x, c_y, x2, y2);
	
	draw_text(x2, y2, string(i));
}

scr_draw_hp_bar(x, y, width, 2);