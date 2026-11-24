if (state != States.Select && state != States.Fail && state != States.Success) {
	exit;	
}

draw_sprite_ext(sNine, 0, info_x, global.Interface.Hud.height, (global.GUI_WIDTH - info_x) / 64, (global.textbox_y1 - global.Interface.Hud.height) / 64, 0, c_white, 1);

scr_draw_cost(info_x + SPACING, global.Interface.Hud.height, global.data.Resources, fText, "Cost");