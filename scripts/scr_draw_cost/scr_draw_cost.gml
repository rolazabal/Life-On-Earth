function scr_draw_cost(_x, _y, cost, font) {
	draw_set_color(c_white);
	draw_set_font(font);
	var line_height = string_height("A");
	var list = ["rock", "metal", "plastic"];
	var sprites = [sMatRock, sMatMetal, sMatPlastic];
	var len = array_length(list);
	var line = 0;
	draw_text(_x, _y + line++ * line_height, "Cost");
	for (var i = 0; i < len; i ++) {
		if (struct_exists(cost, list[i])) {
			var price = cost[$ list[i]];
			draw_sprite(sprites[i], 0, _x, _y + line * line_height);
			draw_text(_x + sprite_get_width(sprites[i]), _y + line++ * line_height, string(price));
		}
	}
}