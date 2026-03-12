title = "Items";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = display_get_gui_width();
y2 = display_get_gui_height();

draw_set_font(fText);
height = string_height("A");

t_box_y = display_get_gui_height() * (2/3);
c_box = noone;
t_box = noone;

function _delete() {
	ds_queue_enqueue(oMenu.basura, t_box);
	ds_queue_enqueue(oMenu.basura, c_box);
	ds_queue_enqueue(oMenu.basura, self);
}

function update_list() {
	ds_queue_enqueue(oMenu.basura, c_box);
	var i_len = array_length(global.data.Inventory);
	var item_names = [];
	for (var i = 0; i < i_len; i ++) {
		array_push(item_names, global.data.Inventory[i].name);	
	}
	c_box = scr_choice(x1, y1 * 2, x2, t_box_y, item_names);
	update_desc();
}

function update_desc() {
	ds_queue_enqueue(oMenu.basura, t_box);
	var i_len = array_length(global.data.Inventory);
	if (i_len > 0) {
		var desc = global.data.Inventory[c_box.cursor].description;
		t_box = scr_text(x1, t_box_y, x2, y2, 1, desc, 0);
	}
}