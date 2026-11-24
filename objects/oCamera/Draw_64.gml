if (!global.debug) {
	exit;	
}

draw_set_font(fSmallText);
draw_set_color(c_purple);
draw_text(0, global.GUI_HEIGHT - 20, "camera: " + string(culling) + " " + string(flame_rendered) + " " + string(flame_radio));