title = "Items [" + global.control_lingo.a_button + ": use an item]";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

draw_set_font(fText);
height = string_height("A");

t_box_y = global.textbox_y1;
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
	
	var slots = [];
	
	for (var i = 0; i < i_len; i ++) {
		var slot = global.data.Inventory[i];
		
		array_push(slots, slot.item.name + " x" + string(slot.quant));	
	}
	
	c_box = scr_choice(x1, y1 * 2, x2, t_box_y, slots);
	
	c_box.parent = id;
	
	update_desc();
}

function update_desc() {
	ds_queue_enqueue(oMenu.basura, t_box);
	
	var i_len = array_length(global.data.Inventory);
	
	if (i_len > 0) {
		var desc = global.data.Inventory[c_box.cursor].item.description;
		
		t_box = scr_text(x1, t_box_y, x2, y2, desc, 1, 0, true, false);
	}
}

function choice_update() {
	update_desc();
}