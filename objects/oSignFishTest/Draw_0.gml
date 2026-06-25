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
		
		draw_sprite(sCursor, 0, x - 32, y); // draw fishing rod
		break;
	case global.Directions.S:
		image_index = 3;
		break;
}

draw_sprite_ext(bot.sprite, image_index, x, y, 1, 1, 0, bot.color, 1);