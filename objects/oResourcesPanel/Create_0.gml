STR_TITLE = "Resources";
FNT_TITLE = fItalyText;
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

SPACING = 4;

draw_set_font(fText);
height = string_height("A");

function _delete() {
	ds_queue_enqueue(oMenu.basura, self);
}