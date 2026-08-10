if (!onFloor) {	
	draw_sprite_ext(sShadow, 0, x + spr_width / 2, y + spr_height, 1, 1, 0, c_white, 0.25);	
}

draw_sprite_ext(sprite_index, 0, x, y - v_y, 1, 1, 0, c_white, image_alpha);