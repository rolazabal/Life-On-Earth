title = "Settings";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");

toggles = [oGame.toggle_bgm, oGame.toggle_sfx];
values = [global.data.Settings.bgm, global.data.Settings.sfx]; // make toggle box
options = get_options();

c_box = noone;

function _delete() {
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, self);	
}

function get_options() {
	var ret = [];
	array_push(ret, global.data.Settings.bgm ? "Music (on)" : "Music (off)");
	array_push(ret, global.data.Settings.sfx ? "Sound effects (on)" : "Sound effects (off)");
	return ret;
}

function update_choices() {
	var cur = c_box.cursor;
	ds_queue_enqueue(oMenu.basura, c_box);
	options = get_options();
	c_box = scr_choice(x1, y1 * 2, x2, y2, options);
	c_box.cursor = cur;
}