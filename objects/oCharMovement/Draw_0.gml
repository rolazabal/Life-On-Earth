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
	draw_sprite(sShadow, 0, x, y);
	
	// set y_off
	if (alarm[ALARMS.Hop.index] > ALARMS.Hop.steps / 2) {
		y_off = lerp(y_off, HOP_HEIGHT, HOP_ADV);	
	} else {
		y_off = lerp(y_off, 0, 1 - HOP_ADV);
	}
}

draw_sprite(sprite_index, image_index, x, y + y_off);