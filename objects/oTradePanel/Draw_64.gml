var draw_x = x2 - cost_box_width;
draw_set_color(c_purple);
draw_rectangle(draw_x, y1, x2, y2, false);

scr_draw_cost(draw_x, y1, global.data.Resources, fText, "Resources");

/*
var list = ["rock", "metal", "plastic"];
var sprites = [sMatRock, sMatMetal, sMatPlastic];
var len = array_length(list);
var line = 0;
draw_set_color(c_white);
draw_text(draw_x, y1 + line++ * line_height, "Resources");
for (var i = 0; i < len; i ++) {
	var on_hand = global.data.Resources[$ list[i]];
	draw_sprite_ext(sprites[i], 0, draw_x, y1 + line * line_height, 1, 1, 0, c_white, 1);
	draw_text(draw_x + sprite_get_width(sprites[i]), y1 + line++ * line_height, string(on_hand));
}*/

if (c_box.cursor != 0) {
	var cost = stock[c_box.cursor - 1].cost;
	scr_draw_cost(draw_x, t_box_y, cost, fText, "Cost");
	/*
	line = 0;
	
	draw_text(draw_x, t_box_y + line++ * line_height, "Cost");
	for (var i = 0; i < len; i ++) {
		if (struct_exists(cost, list[i])) {
			var price = cost[$ list[i]];
			draw_sprite_ext(sprites[i], 0, draw_x, t_box_y + line * line_height, 1, 1, 0, c_white, 1);
			draw_text(draw_x + sprite_get_width(sprites[i]), t_box_y + line++ * line_height, string(price));
		}
	}
	*/
} else {
	draw_set_color(c_black);
	draw_rectangle(x1, t_box_y, x2 - cost_box_width, y2, false);
}