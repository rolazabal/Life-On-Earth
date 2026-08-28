draw_sprite(sEarth, 0, room_width / 2, room_height / 2);

draw_set_font(fTitle);
draw_set_color(c_yellow);
draw_set_halign(fa_center);

var y_off = round(5 * sin(angle));

draw_text(room_width / 2, 16 + y_off, "Life On Earth");
draw_set_halign(fa_left);

draw_set_color(c_aqua);
draw_set_font(fSmallText);
draw_set_halign(fa_center);
draw_text(global.gWidth / 2, global.gHeight - 16, "Ricardo Olazabal 2026 " + VER_STR);
draw_set_halign(fa_left);