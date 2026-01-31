alpha = 1;
col = c_white;

if (!buildable) {
	alpha = .5;	
	col = c_red;
}

draw_sprite_ext(sSolarPanel, 0, x, y, 1, 1, 0, col, alpha);