// draw flames
var draw_x = x;
var draw_y = y;

if (invert) {
	draw_x -= 32 + width;	
}

for (var i = 0; i < n_flames; i ++) {
	draw_sprite(sFlame, img + i, draw_x, draw_y);
	if (invert) {
		draw_x -= width;	
	} else {
		draw_x += width;
	}
	//draw_y += height;
}