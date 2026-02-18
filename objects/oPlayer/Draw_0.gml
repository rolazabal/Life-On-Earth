/*
if (alarm[0] != -1) {
	//draw_sprite(sSlash, 0, x, y);
	if (dir == Directions.E) {
		img = 4;
	} else if (dir == Directions.W) {
		img = 7;
	} else if (dir == Directions.S) {
		img = 1;
	} else {
		img = 10;	
	}
	if (alarm[0] <= attack_steps / 2 + 2) {
		if (dir == Directions.E) {
			img = 5;
		} else if (dir == Directions.W) {
			img = 8;	
		} else if (dir == Directions.S) {
			img = 2;	
		} else {
			img = 11;	
		}
	}
	draw_sprite(sMain, img, x, y);
} else if (alarm[3] != -1) {
	if (alarm [3] < 5) {
		img = 2;
	} else if (alarm[3] < 11) {
		img = 5;
	} else if (alarm[3] < 17) {
		img = 11;
	} else {
		img = 8;
	}
	draw_sprite(sMain, img, x, y);
} else {
	switch(dir) {
		case Directions.E:
			img = 0;
			break;
		case Directions.N:
			img = 2;
			break;
		case Directions.W:
			img = 4;
			break;
		case Directions.S:
			img = 6;
			break;
	}
	if (alarm[1] == -1 || alarm[1] % 2 == 0) {
		draw_sprite_ext(sPlayer, img, x, y, 1, 1, 0, c_white, 1);
		//draw_rectangle(b_x, b_y, b_x + 16, b_y + 16, false);

	}
}
*/

switch(anim_state) {
	case AnimStates.WALK:
		sprite_index = sPlayerWalkWest;
		image_speed = 1;
		switch(dir) {
			case global.Directions.E:
				image_xscale = -1;
				sprite_set_offset(sPlayerWalkWest, 32, 0);
				break;
			case global.Directions.S:
				sprite_index = sPlayerWalkSouth;
				break;
			default:
				image_xscale = 1;
				draw_set_halign(fa_left);
				sprite_set_offset(sPlayerWalkWest, 0, 0);
				break;
		}
		break;
	case AnimStates.ATTACK1:
	
		break;
	case AnimStates.ATTACK2:
	
		break;
	case AnimStates.HURT:
	
		break;
	default:
		image_xscale = 1;
		sprite_index = sPlayer;
		image_speed = 0;
		switch(dir) {
			case global.Directions.E:
				image_index = 0;
				break;
			case global.Directions.N:
				image_index = 2;
				break;
			case global.Directions.W:
				image_index = 4;
				break;
			case global.Directions.S:
				image_index = 6;
				break;
		}
		break;
}

draw_self();