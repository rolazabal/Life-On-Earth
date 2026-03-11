draw_set_color(c_purple);
var draw_x = x2 - cost_box_width;
draw_rectangle(draw_x, y1, x2, y2, false);

var list = ["rock", "metal", "plastic"];
var sprites = [sMatRock, sMatMetal, sMatPlastic];
var len = array_length(list);
var line = 0;
draw_set_color(c_white);
for (var i = 0; i < len; i ++) {
	var on_hand = global.data.Resources[$ list[i]];
	draw_sprite_ext(sprites[i], 0, draw_x, y1 + line * line_height, 2, 2, 0, c_white, 1);
	draw_text(draw_x + sprite_get_width(sprites[i]) * 2, y1 + line++ * line_height, string(on_hand));
}

if (c_box.cursor != 0) {
	line = 0;
	var cost = stock[c_box.cursor - 1].cost;
	for (var i = 0; i < len; i ++) {
		if (struct_exists(cost, list[i])) {
			var price = cost[$ list[i]];
			//draw_text(draw_x, y1 + line++ * line_height, list[i] + "s:");
			draw_sprite_ext(sprites[i], 0, draw_x, t_box_y + line * line_height, 2, 2, 0, c_white, 1);
			draw_text(draw_x + sprite_get_width(sprites[i]) * 2, t_box_y + line++ * line_height, string(price));
			//draw_text(draw_x, y1 + line++ * line_height, string(net));
		}
	}
}