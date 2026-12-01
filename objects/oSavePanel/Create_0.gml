STR_TITLE = "Save";
FNT_TITLE = fItalyText;
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");

States = {
	Select: 0,
	Save: 1,
	Quit: 2,
};
state = States.Select;

options = ["Save and continue", "Save and quit"];

t_box_y = global.textbox_y1;
c_box = noone;
t_box = noone;

continue_text = "Saved!";
quit_text = "Saved, see you soon!";

if (global.DEMO) {
	STR_TITLE = "End demo"
	options = ["Quit to title"]
	quit_text = "Thanks for playing!";	
}

function _delete() {
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, t_box);
	ds_queue_enqueue(oMenu.basura, self);	
}

function update_desc(text) {
	ds_queue_enqueue(oMenu.basura, t_box);
	t_box = scr_text(x1, t_box_y, x2, y2, text, 1, 0, false, true);
}