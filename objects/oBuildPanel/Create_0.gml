global.Interface.Hud.set_opaque(true);

SPACING = 4;

States = {
	Select: 0,
	Place: 1,
	End: 2,
	Transition: 3
};
state = States.Select;

info_width = 128;
draw_set_font(fText);
line_height = string_height("A");

c_x1 = 0;
c_y1 = global.Interface.Hud.height;
c_x2 = global.gWidth - info_width;
c_y2 = global.textbox_y1;

var choices = ["Solar panel I"];

if (global.data.Progress.unlock2) {
	array_push(choices, "Solar panel II");
}

if (global.data.Progress.unlock4) {
	array_push(choices, "Solar panel III");
}

if (global.data.Progress.unlock6) {
	array_push(choices, "Solar panel IV");
}

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, choices);
c_box.parent = id;

function choice_update() {
	selected_type = c_box.cursor;
}

build_text = "Thanks! ^It'll be ready tomorrow!";

var lingo = global.control_lingo;
place_tip = lingo.b_button + ": back, " + lingo.a_button + ": build";

deny_text = "Looks like you're short on materials.";

t_x1 = global.textbox_x1;
t_y1 = global.textbox_y1;
t_x2 = global.textbox_x2;
t_y2 = global.textbox_y2;
t_box = noone;

selected_type = 0;
cursor = noone;

function return_to_shop() {
	global.Interface.Bots.show();
	global.Interface.Hud.display_hp();
	instance_destroy(cursor);
	room_goto(rWorkshop);
}

function _delete() {
	global.Interface.Hud.set_opaque(false);
	ds_queue_enqueue(oShopMenu.basura, c_box);
	ds_queue_enqueue(oShopMenu.basura, self);	
}