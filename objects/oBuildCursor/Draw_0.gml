alpha = 1;
col = c_white;

if (!buildable) {
	alpha = .5;	
	col = c_red;
}
sprite_set_offset(sPanel1, 0, 0);
draw_sprite_ext(sPanel1, 0, x, y, 1, 1, 0, col, alpha);