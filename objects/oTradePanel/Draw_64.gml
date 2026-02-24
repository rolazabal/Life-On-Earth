draw_set_color(c_purple);
var draw_x = x2 - cost_box_width;
draw_rectangle(draw_x, y1, x2, y2, false);
if (c_box.cursor != 0) {
	var line = 0;
	var cost = stock[c_box.cursor - 1].cost;
	draw_set_color(c_white);
	var list = ["rock", "metal", "plastic"];
	var sprites = [sMatRock, sMatMetal, sMatPlastic];
	var len = array_length(list);
	for (var i = 0; i < len; i ++) {
		if (struct_exists(cost, list[i])) {
			var on_hand = global.data.Resources[$ list[i]];
			var price = cost[$ list[i]];
			var net = on_hand - price;
			//draw_text(draw_x, y1 + line++ * line_height, list[i] + "s:");
			draw_sprite_ext(sprites[i], 0, draw_x, y1 + line * line_height, 2, 2, 0, c_white, 1);
			draw_text(draw_x + sprite_get_width(sprites[i]) * 2, y1 + line++ * line_height, string(on_hand) + " - " + string(price) + " = " + string(net));
			//draw_text(draw_x, y1 + line++ * line_height, string(net));
		}
	}
}