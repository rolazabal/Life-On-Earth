title = "Settings";
x1 = 0;
y1 = 64;
x2 = display_get_gui_width();
y2 = display_get_gui_height();

draw_set_font(fText);
height = string_height("A");

States = {
	Select: 0,
	Save: 1,
	Quit: 2,
};
state = States.Select;

options = ["Save and continue", "Save and quit"];

t_box_y = display_get_gui_height() * .75;
c_box = noone;
t_box = noone;

continue_text = "Saved!";
quit_text = "Saved, see you soon!";

function _delete() {
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, t_box);
	ds_queue_enqueue(oMenu.basura, self);	
}

function update_desc(text) {
	ds_queue_enqueue(oMenu.basura, t_box);
	t_box = scr_text(x1, t_box_y, x2, y2, 1, text, 0);
}