title = "Treasure";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");

if (global.data.Progress.treasure1_collected) {
	treasure = ["Wonderful treasure"];
	desc = ["The first treasure in the game!"];
} else {
	treasure = [];
	desc = [];
}

t_box_y = y2 * (2/3);
c_box = noone;
t_box = noone;

function _delete() {
	ds_queue_enqueue(oMenu.basura, t_box);
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, self);
}

function update_desc() {
	ds_queue_enqueue(oMenu.basura, t_box);
	if (array_length(desc) == 0) {
		return;	
	}
	t_box = scr_text(x1, t_box_y, x2, y2, 1, desc[c_box.cursor], 0);
}