switch(state) {
	case States.Select:
		draw_set_color(c_dkgrey);
		draw_rectangle(c_x1, TITLE_HEIGHT, global.GUI_WIDTH, c_y1, false);

		draw_set_color(c_white);
		draw_set_font(FNT_TITLE);
	
		draw_text(c_x1, TITLE_HEIGHT, STR_TITLE);
		
		var draw_x = c_x2;
		//draw_set_color(c_navy);
		//draw_rectangle(draw_x, c_y1, global.gWidth, global.gHeight, false);
		
		draw_sprite_ext(sNine, 0, draw_x, c_y1, (global.GUI_WIDTH - draw_x) / 64, (c_y2 - c_y1) / 64, 0, c_white, 1);
		
		scr_draw_cost(draw_x + SPACING, c_y1, global.data.Resources, fText, "Resources");
		
		// draw sprite
		draw_sprite_ext(sNine, 0, c_x1, c_y2, 1, (global.GUI_HEIGHT - c_y2) / 64, 0, c_white, 1);
		
		var sprite = global.panel_types[selected_type].sprite;
		draw_sprite_ext(sprite, 0, c_x1, c_y2 + sprite_get_yoffset(sprite), 1, 1, 0, c_white, 1);
		
		// draw stats
		draw_sprite_ext(sNine, 0, c_x1 + 64, c_y2, (c_x2 - (c_x1 + 64)) / 64, (global.GUI_HEIGHT - c_y2) / 64, 0, c_white, 1);
		//draw_set_color(c_black);
		//draw_rectangle(c_x1 + 64, c_y2, c_x2, global.gHeight, false);
		
		draw_set_color(c_white);
		
		draw_text(c_x1 + 64 + SPACING, c_y2, "Stats");
		
		draw_set_font(fSmallText);
		var strings = ["Durability: ", "Output: "];
		
		draw_text(c_x1 + 64 + SPACING, c_y2 + 20, strings[0]);
		
		var star_x = c_x1 + 64 + string_width(strings[0]) + SPACING;
		for (var i = 0; i < 5; i ++) {
			draw_sprite(sStar, (global.panel_types[selected_type].durability < i) ? 1 : 0, star_x, c_y2 + 20);
			star_x += 16;
		}
		
		draw_text(c_x1 + 64 + SPACING, c_y2 + 40, strings[1]);
		
		star_x = c_x1 + 64 + string_width(strings[1]) + SPACING;
		for (var i = 0; i < 5; i ++) {
			draw_sprite(sStar, (global.panel_types[selected_type].energy < i) ? 1 : 0, star_x, c_y2 + 40);
			star_x += 16;
		}
		
		// draw cost
		draw_sprite_ext(sNine, 0, draw_x, t_y1, (global.GUI_WIDTH - draw_x) / 64, (global.GUI_HEIGHT - t_y1) / 64, 0, c_white, 1);
		
		var cost = global.panel_types[selected_type].cost;
		scr_draw_cost(draw_x + SPACING, t_y1, cost, fText, "Cost");
		break;
}