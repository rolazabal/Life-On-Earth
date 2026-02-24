var alpha = 1;
var col = c_white;

if (!buildable) {
	var alpha = .5;	
	var col = c_red;
}

draw_sprite_ext(sprite_index, 0, x, y, 1, 1, 0, col, alpha);