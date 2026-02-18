States = {
	Select: 0,
	Transition: 1,
	Place: 2,
	End: 3
};
state = States.Select;

info_width = 356;

c_x1 = 0;
c_y1 = 64;
c_x2 = display_get_gui_width() - info_width;
c_y2 = display_get_gui_height();
c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, ["back", "0", "1"]);

selected_type = 0;
cursor = noone;

function return_to_shop() {
	oCamera.set_target(oPlayer);
	instance_destroy(cursor);
	room_goto(rWorkshop);
}

function _delete() {
	ds_queue_enqueue(oShopMenu.basura, c_box);
	ds_queue_enqueue(oShopMenu.basura, self);	
}