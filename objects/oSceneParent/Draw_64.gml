if (!active) {
	exit;	
}

// draw fade
if (alarm[0] >= 0) {
	screen_alpha = alarm[0] / effect_time;
}
if (alarm[1] >= 0) {
	screen_alpha = (effect_time - alarm[1]) / effect_time;
}
draw_sprite_stretched_ext(sFade, 0, 0, 0, display_get_gui_width(), display_get_gui_height(), fade_color, 1 - screen_alpha);

// draw overlays on top
var o_len = array_length(overlays);
for (var i = 0; i < o_len; i ++) {
	var o = overlays[i];
	draw_sprite_ext(o.spr_id, o.img, o._x, o._y, o.scale, o.scale, 0, c_white, o.alpha);
}

if (!global.debug) {
	exit;	
}

var debug_line_height = 12;
draw_set_font(fSmallText);

for (var i = 0; i < o_len; i ++) {
	var o = overlays[i];
	var _str = string(o.spr_id) + " " + string(o.img) + " a: " + string(o.alpha) + " s: " + string(o.scale) + " x: " + string(o._x) + " y: " + string(o._y);
	draw_text(0, 0 + i * debug_line_height, _str);	
}