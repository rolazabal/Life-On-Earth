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

var choices = ["back", "Panel level 1"];

if (global.data.Progress.unlock2) {
	array_push(choices, "Panel level 2");
}

if (global.data.Progress.unlock4) {
	array_push(choices, "Panel level 3");
}

if (global.data.Progress.unlock6) {
	array_push(choices, "Panel level 4");
}

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, choices);

built_text = "Thanks! ^It'll be ready tomorrow!";
place_tip = "X: back, C: build here";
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
	ds_queue_enqueue(oShopMenu.basura, c_box);
	ds_queue_enqueue(oShopMenu.basura, self);	
}