depth = scr_get_depth("Instances");

switch(dir) {
	case global.Directions.E:
		draw_sprite(sChar, 0, x, y);
		break;
	case global.Directions.NE:
		draw_sprite(sChar, 1, x, y);
		break;
	case global.Directions.N:
		draw_sprite(sChar, 2, x, y);
		break;
	case global.Directions.NW:
		draw_sprite(sChar, 3, x, y);
		break;
	case global.Directions.W:
		draw_sprite(sChar, 4, x, y);
		break;
	case global.Directions.SW:
		draw_sprite(sChar, 5, x, y);
		break;
	case global.Directions.S:
		draw_sprite(sChar, 6, x, y);
		break;
	case global.Directions.SE:
		draw_sprite(sChar, 7, x, y);
		break;
}