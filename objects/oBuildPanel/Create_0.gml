States = {
	Select: 0,
	Place: 2,
	Built: 3,
	End: 4,
	Transition: 5,
};
state = States.Select;

info_width = 356;

c_x1 = 0;
c_y1 = 54;
c_x2 = display_get_gui_width() - info_width;
c_y2 = display_get_gui_height();
c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, ["back", "0", "1"]);

built_text = "Thanks! ^It'll be ready tomorrow!";
place_tip = "B: back, A: build here";

t_x1 = 0;
t_y1 = 0;
t_x2 = 0;
t_y2 = 0;

selected_type = 0;
cursor = noone;

function return_to_shop() {
	global.Interface.Camera.set_target(oPlayer);
	global.Interface.Hud.display_hp();
	instance_destroy(cursor);
	room_goto(rWorkshop);
}

function _delete() {
	ds_queue_enqueue(oShopMenu.basura, c_box);
	ds_queue_enqueue(oShopMenu.basura, self);	
}