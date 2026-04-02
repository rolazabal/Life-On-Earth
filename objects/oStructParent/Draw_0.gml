exit;
image_alpha = .5;
draw_self();
draw_set_color(c_white);
draw_set_font(fDebug);
draw_text(x, y, sprite_get_name(sprite_index));