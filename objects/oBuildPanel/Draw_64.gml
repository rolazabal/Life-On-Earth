switch(state) {
	case States.Select:
		var draw_x = c_x2;
		draw_set_color(c_purple);
		draw_rectangle(draw_x, c_y1, global.gWidth, global.gHeight, false);
		
		scr_draw_cost(draw_x, c_y1, global.data.Resources, fText, "Resources");
		
		var c = c_box.cursor - 1;
		if (c < 0) {
			exit;
		}
		// draw sprite
		draw_sprite_ext(global.panel_types[c].sprite, 0, c_x1, c_y2, 1, 1, 0, c_white, 1);
		
		// draw stats
		
		// draw cost
		var cost = global.panel_types[c_box.cursor - 1].cost;
		scr_draw_cost(draw_x, t_y1, cost, fText, "Cost");
		break;
}