var alpha = buildable ? 1 : .5;
var col = buildable ? c_white : c_red;

draw_sprite_ext(sprite_index, img, x, y, 1, 1, 0, col, alpha);