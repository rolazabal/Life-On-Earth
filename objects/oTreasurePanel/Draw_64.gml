draw_set_color(oMenu.accent_color);
draw_rectangle(x1, y1, x2, y1 + global.Interface.Hud.height, false);

draw_set_color(c_white);
draw_set_font(FNT_TITLE);

draw_text(x1, y1, STR_TITLE);

draw_set_color(c_black);
draw_rectangle(x1, t_box_y, x2, y2, false);

if (selected_treasure == noone) {
	exit;	
}

draw_sprite_ext(sNine, 0, x1, t_box_y, image_width / 64, (global.GUI_HEIGHT - t_box_y) / 64, 0, c_white, 1);

draw_sprite(sTreasures, selected_treasure.slot, x1, t_box_y);