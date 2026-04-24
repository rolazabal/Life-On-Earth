switch(state) {
	case States.Select:
		var draw_x = c_x2;
		draw_set_color(c_navy);
		draw_rectangle(draw_x, c_y1, global.gWidth, global.gHeight, false);
		
		scr_draw_cost(draw_x, c_y1, global.data.Resources, fText, "Resources");
		
		var c = c_box.cursor - 1;
		if (c < 0) {
			draw_set_color(c_black);
			draw_rectangle(c_x1, c_y2, c_x2, global.gHeight, false);
			exit;
		}
		// draw sprite
		var sprite = global.panel_types[c].sprite;
		
		draw_sprite_ext(sprite, 0, c_x1, c_y2 + sprite_get_yoffset(sprite), 1, 1, 0, c_white, 1);
		
		// draw stats
		draw_set_color(c_black);
		draw_rectangle(c_x1 + 64, c_y2, c_x2, global.gHeight, false);
		
		draw_set_color(c_white);
		var strings = ["Durability", "Output"];
		
		draw_text(c_x1 + 64, c_y2, strings[0]);
		
		var star_x = c_x1 + 64 + string_width(strings[0]);
		for (var i = 0; i < 5; i ++) {
			draw_sprite(sStar, (global.panel_types[c].durability < i) ? 1 : 0, star_x, c_y2);
			star_x += 16;
		}
		
		draw_text(c_x1 + 64, c_y2 + 20, strings[1]);
		
		star_x = c_x1 + 64 + string_width(strings[1]);
		for (var i = 0; i < 5; i ++) {
			draw_sprite(sStar, (global.panel_types[c].energy < i) ? 1 : 0, star_x, c_y2 + 20);
			star_x += 16;
		}
		
		// draw cost
		var cost = global.panel_types[c_box.cursor - 1].cost;
		scr_draw_cost(draw_x, t_y1, cost, fText, "Cost");
		break;
}