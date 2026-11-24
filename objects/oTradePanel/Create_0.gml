global.Interface.Hud.set_opaque(true);

FNT_TITLE = fItalyText;
STR_TITLE = "Trade";
TITLE_HEIGHT = global.Interface.Hud.height;

x1 = 0;
y1 = TITLE_HEIGHT;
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

SALE_DAY = 1;

sale = (room == rWorkshop && global.week_day == SALE_DAY);

SALE_MULT = .6;

inventory = global.Interface.Game.get_shop_inventory();

selected_item = noone;
selected_cost = {};

SPACING = 4;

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
	
	selected_item = inventory[c_box.cursor];
	
	update_cost();
	
	t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, selected_item.description, 1, 0, true, false);
}

function update_cost() {
	selected_cost = get_number_cost(selected_item.cost);	
}

function get_number_cost(cost) {
	var ret = {};
	
	var names = struct_get_names(cost);
	
	var n_len = array_length(names);
	for (var i = 0; i < n_len; i ++) {
		var price = cost[$ names[i]];
		
		if (sale) {
			price = ceil(price * SALE_MULT);
		}
		
		struct_set(ret, names[i], price * number);
	}
	
	return ret;
}

function choice_update() {
	update_desc();
}

function init_choices() {
	if (instance_exists(c_box)) {
		ds_queue_enqueue(parent.basura, c_box);
	}
	
	var names = [];
	var len = array_length(inventory);
	//array_push(names, "back");
	for (var i = 0; i < len; i ++) {
		array_push(names, inventory[i].name);	
	}
	
	c_box = scr_choice(x1, y1 + TITLE_HEIGHT, x2 - cost_box_width, t_box_y, names);
	c_box.parent = id;
	update_desc();
}

t_box_y = global.textbox_y1;
cost_box_width = 128;
t_box = noone;
c_box = noone;

init_choices();