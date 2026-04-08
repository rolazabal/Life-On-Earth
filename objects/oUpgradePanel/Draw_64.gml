if (state != States.Select && state != States.Fail && state != States.Success) {
	exit;	
}

draw_set_color(c_purple);
draw_rectangle(info_x, global.Interface.Hud.height, global.gWidth, global.textbox_y1, false);

scr_draw_cost(info_x, global.Interface.Hud.height, global.data.Resources, fText, "Cost");