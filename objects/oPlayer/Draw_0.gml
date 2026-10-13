if (global.debug) {
	draw_set_font(fSmallText);
	draw_set_color(c_white);
	draw_text(x, y - 32, string(x) + ", " + string(y));
	draw_text(x, y - 16, string(alarm[4]) + " - " + string(Alarms.Heat.store));
}

switch(anim_state) {
	case AnimStates.WALK:
		image_speed = (global.b) ? 1.5 : 1;
		switch(dir) {
			case global.Directions.NE:
			case global.Directions.SE:
			case global.Directions.E:
				sprite_index = sPlayerWalkEast;
				break;
			case global.Directions.N:
				sprite_index = sPlayerWalkNorth;
				break;
			case global.Directions.NW:
			case global.Directions.SW:
			case global.Directions.W:
				sprite_index = sPlayerWalkWest;
				break;
			case global.Directions.S:
				sprite_index = sPlayerWalkSouth;
				break;
		}
		break;
	case AnimStates.HURT:
		sprite_index = sPlayerFloor;
	case AnimStates.ATTACK1:
	case AnimStates.ATTACK2:
		break;
	default:
		sprite_index = sPlayerIdle;
		image_speed = 0;
		switch(dir) {
			case global.Directions.NE:
			case global.Directions.SE:
			case global.Directions.E:
				image_index = 0;
				break;
			case global.Directions.N:
				image_index = 1;
				break;
			case global.Directions.NW:
			case global.Directions.SW:
			case global.Directions.W:
				image_index = 2;
				break;
			case global.Directions.S:
				image_index = 3;
				break;
		}
		break;
}

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, image_blend, image_alpha);