title = "Settings";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");

toggles = [oGame.toggle_bgm, oGame.toggle_sfx];
values = [global.data.Settings.bgm, global.data.Settings.sfx]; // make toggle box
options = ["Music", "Sound effects"];

c_box = noone;

function _delete() {
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, self);	
}