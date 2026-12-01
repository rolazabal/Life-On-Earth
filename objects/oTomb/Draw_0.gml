draw_self();

if (!global.debug) {
	exit;	
}

draw_set_font(fText);
draw_set_color(c_white);

draw_text(x, y, string(ref.bot.name));