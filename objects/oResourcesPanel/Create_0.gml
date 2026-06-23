title = "Resources";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");

function _delete() {
	ds_queue_enqueue(oMenu.basura, self);
}