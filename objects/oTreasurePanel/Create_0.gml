title = "Inventory";
x1 = 0;
y1 = 64;
x2 = display_get_gui_width();
y2 = display_get_gui_height();

draw_set_font(fText);
height = string_height("A");

//treasure = ["Map", "Orb", "Scrungle", "Rope", "Memory", "Zinc", "Rare stone", "Scrap wire", "1", "2", "3", "4"];
//desc = ["A map to treasure.", "What.", "A worthless object.", "A rope.", "Computer memory", "A", "A", "A", "A", " ", " ", " ", " "];

t_box_y = display_get_gui_height() * .75;
c_box = noone;
t_box = noone;

function _delete() {
	ds_queue_enqueue(oMenu.basura, t_box);
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, self);
}

function update_desc() {
	ds_queue_enqueue(oMenu.basura, t_box);
	t_box = scr_text(x1, t_box_y, x2, y2, 1, desc[c_box.cursor], 0);
}