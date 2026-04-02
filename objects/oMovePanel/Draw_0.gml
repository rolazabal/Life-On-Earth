if (state != States.Select) {
	exit;	
}

depth = -100;

// draw panel hud
var panel = panels[panel_index]._id;
var panel_width = sprite_get_width(panel.sprite_index);

var font = fSmallText;
draw_set_font(font);
var header_str = "< Panel " + string(panel_index + 1) + "/" + string(len) + " >";
var header_height = string_height(header_str);

var box_width = string_width(header_str);
var box_height = header_height;//64;
var box_y = panel.y - box_height;
var box_x = panel.x + ((panel_width - box_width) / 2);

draw_set_color(c_black);
draw_rectangle(box_x, box_y, box_x + box_width, box_y + box_height, false);

draw_set_color(c_white);
draw_text(box_x, box_y, header_str);

/*
var cost = global.panel_types[panels[panel_index].type].cost;
scr_draw_cost(box_x, box_y + header_height, cost, font);
*/