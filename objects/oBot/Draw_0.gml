//draw_set_font(fDebug);
//draw_set_color(c_white);
//draw_text(x, y - 16, bot.name + " " + string(state));
var img = 0;
var a = 1;

switch(state) {
	case States.Appearing:
		//image_speed = 0;
		a = 1 - (alarm[1] / fade_steps);	
		break;
	case States.Dissapearing:
		//image_speed = 0;
		a = alarm[1] / fade_steps;
		break;
	default:
		a = 1;
		//image_speed = 0;
		switch(dir) {
			case global.Directions.SE:
			case global.Directions.NE:
			case global.Directions.E:
				img = 0;
				break;
			case global.Directions.N:
				img = 1;
				break;
			case global.Directions.SW:
			case global.Directions.NW:
			case global.Directions.W:
				img = 2;
				break;
			case global.Directions.S:
				img = 3;
				break;
		}
}

draw_sprite_ext(bot.sprite, img, x, y, 1, 1, 0, bot.color, a);