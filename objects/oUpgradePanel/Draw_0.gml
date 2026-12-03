if (state != States.Select && state != States.Success && state != States.Fail) {
	exit;	
}

depth = -100;

// draw panel hud
var panel = global.data.Cluster.panels[panels[panel_index]]._id;
var panel_width = sprite_get_width(panel.sprite_index);

var font = fSmallText;
draw_set_font(font);
var header_str = "< Panel " + string(panel_index + 1) + "/" + string(len) + " >";
var header_height = string_height(header_str);

var box_width = string_width(header_str);
var box_height = 80;
var box_y = panel.y - box_height + 4;
var box_x = panel.x + ((panel_width - box_width) / 2);

draw_set_color(c_black);
draw_rectangle(box_x, box_y, box_x + box_width, box_y + box_height, false);

draw_set_color(c_white);
draw_text(box_x, box_y, header_str);

scr_draw_cost(box_x, box_y + header_height, cost, font, "Cost");