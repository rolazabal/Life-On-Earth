switch(dir) {
	case global.Directions.SE:
	case global.Directions.NE:
	case global.Directions.E:
		image_index = 0;
		break;
	case global.Directions.N:
		image_index = 1;
		break;
	case global.Directions.SW:
	case global.Directions.NW:
	case global.Directions.W:
		image_index = 2;
		break;
	case global.Directions.S:
		image_index = 3;
		break;
}

var y_off = 0;

if (hopping) {
	// draw shadow
	var x_off = sprite_get_width(sprite_index) / 2 - sprite_get_xoffset(sprite_index);
	
	y_off = sprite_get_height(sprite_index) - sprite_get_yoffset(sprite_index);
	
	draw_sprite_ext(sShadow, 0, x + x_off, y + y_off - 4, 1, 1, 0, c_white, .5);
	
	var _x = ALARMS.Hop.steps - alarm[ALARMS.Hop.index];
	
	y_off = parabola(_x) / hop_factor;
}

draw_sprite_ext(sprite_index, image_index, x, y - y_off, 1, 1, 0, color, 1);