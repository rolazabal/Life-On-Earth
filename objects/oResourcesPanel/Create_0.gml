title = "Resources";
x1 = 0;
y1 = 64;
x2 = display_get_gui_width();
y2 = display_get_gui_height();

draw_set_font(fText);
height = string_height("A");

function _delete() {
	ds_queue_enqueue(oMenu.basura, self);
}