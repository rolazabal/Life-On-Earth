  title = "Sound test";
x1 = 0;
y1 = 20;//global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");


language_english = true;

songs = [bgmTitle, bgmTown, bgmTown2, bgmShop, bgmFish, bgmLinn1, bgmLinn3, bgmSunnyday];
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
	c_box = scr_choice(x1, y1 * 2, x2, y2, options);
	c_box.cursor = cur;
}

function toggle_language() {
	language_english = !language_english;	
}