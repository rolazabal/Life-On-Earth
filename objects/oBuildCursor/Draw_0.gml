alpha = 1;
col = c_white;

if (!buildable) {
	alpha = .5;	
	col = c_red;
}

var spr = global.panel_types[type].sprite;
sprite_set_offset(spr, 0, 0);
draw_sprite_ext(spr, 0, x, y, 1, 1, 0, col, alpha);