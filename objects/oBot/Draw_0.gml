//draw_set_font(fDebug);
//draw_set_color(c_white);
//draw_text(x, y - 16, bot.name + " " + string(state));
image_alpha = 1;

switch(state) {
	case States.Appearing:
		//image_speed = 0;
		image_alpha = 1 - (alarm[1] / fade_steps);	
		break;
	case States.Dissapearing:
		//image_speed = 0;
		image_alpha = alarm[1] / fade_steps;
		break;
	default:
		image_alpha = 1;
		//image_speed = 0;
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
}

draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, bot.color, image_alpha);