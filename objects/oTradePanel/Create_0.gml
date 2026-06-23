global.Interface.Hud.set_opaque(true);

title = "Trade";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

trade_text = "Thank you!^ Hope you enjoy it.";
deny_text = "Looks like you're short on materials.";

draw_set_font(fText);
line_height = string_height("A");

n_range = [1, 99];
number = n_range[0];

held = 0;

parent = oShopMenu;

function _delete() {
	global.Interface.Hud.set_opaque(false);
	ds_queue_enqueue(parent.basura, t_box);
	ds_queue_enqueue(parent.basura, c_box);
	ds_queue_enqueue(parent.basura, self);
}

function update_desc() {
	if (instance_exists(t_box)) {
		ds_queue_enqueue(parent.basura, t_box);
	}
	/*if (c_box.cursor == 0) {
		return;
	}*/
	t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, stock[c_box.cursor].description, 1, 0, true, false);
}

function get_number_cost(cost) {
	var ret = {};
	
	var names = struct_get_names(cost);
	
	var n_len = array_length(names);
	for (var i = 0; i < n_len; i ++) {
		struct_set(ret, names[i], cost[$ names[i]] * number);
	}
	
	return ret;
}

function choice_update() {
	update_desc();
}

inventories = [
	[
		global.Items.batteries,
		global.Items.hot_juice,
	],
	[
		global.Items.batteries,
		global.Items.hot_juice,
		global.Items.buff_juice,
		global.Items.invisibility_juice,
	],
	[
		global.Items.batteries,
		global.Items.hot_juice,
		global.Items.buff_juice,
		global.Items.invisibility_juice,
		global.Items.mega_batteries,
		global.Items.attract_juice,
	],
	[
		global.Items.batteries,
		global.Items.hot_juice,
		global.Items.buff_juice,
		global.Items.invisibility_juice,
		global.Items.mega_batteries,
		global.Items.attract_juice,
		global.Items.bread_crumbs
	]
];

if (global.data.Progress.unlock6) {
	stock = inventories[3];
} else if (global.data.Progress.unlock4) {
	stock = inventories[2];
} else if (global.data.Progress.unlock2) {
	stock = inventories[1];
} else {
	stock = inventories[0];
}

function init_choices() {
	if (instance_exists(c_box)) {
		ds_queue_enqueue(parent.basura, c_box);
	}
	
	var names = [];
	var len = array_length(stock);
	//array_push(names, "back");
	for (var i = 0; i < len; i ++) {
		array_push(names, stock[i].name);	
	}
	
	c_box = scr_choice(x1, y1, x2 - cost_box_width, t_box_y, names);
	c_box.parent = id;
	update_desc();
}

t_box_y = global.textbox_y1;
cost_box_width = 128;
t_box = noone;
c_box = noone;

init_choices();