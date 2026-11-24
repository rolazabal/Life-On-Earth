STR_TITLE = "Settings";
FNT_TITLE = fItalyText;
x1 = 0;
y1 = 0;//20;//global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

HEAD_HEIGHT = 20;

draw_set_font(fText);
height = string_height("A");


language_english = true;

toggles = [oGame.toggle_bgm, oGame.toggle_sfx, toggle_language, global.Interface.Camera.toggle_fullscreen];
//values = [global.data.Settings.bgm, global.data.Settings.sfx]; // make toggle box
options = get_options();

c_box = noone;

menu = noone;

function _delete() {
	ds_queue_enqueue(menu.basura, c_box);
	ds_queue_enqueue(menu.basura, self);	
}

function get_options() {
	var ret = [];
	array_push(ret, global.data.Settings.bgm ? "Music (on)" : "Music (off)");
	array_push(ret, global.data.Settings.sfx ? "Sound effects (on)" : "Sound effects (off)");
	array_push(ret, language_english ? "Cheese (off)" : "Cheese (on)");
	array_push(ret, global.data.Settings.fullscr ? "Fullscreen (on)" : "Fullscreen (off)");
	return ret;
}

function update_choices() {
	var cur = c_box.cursor;
	ds_queue_enqueue(menu.basura, c_box);
	options = get_options();
	c_box = scr_choice(x1, y1 + HEAD_HEIGHT, x2, y2, options);
	c_box.cursor = cur;
}

function toggle_language() {
	language_english = !language_english;	
}