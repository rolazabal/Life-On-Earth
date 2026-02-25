title = "Trade";
x1 = 0;
y1 = 54;
x2 = display_get_gui_width();
y2 = display_get_gui_height();

trade_text = "Thank you!^ Hope you enjoy it.";
deny_text = "Looks like you're short on materials.";

stock = [
	global.Items.batteries,
	global.Items.mega_batteries,
	global.Items.unobtainium,
	global.Items.breadcrumbs,
	global.Items.invisible_coat,
	global.Items.buff_juice
];

var names = [];
var len = array_length(stock);
array_push(names, "back");
for (var i = 0; i < len; i ++) {
	array_push(names, stock[i].name);	
}

t_box_y = display_get_gui_height() * .75;
cost_box_width = 512;
c_box = scr_choice(x1, y1, x2 - cost_box_width, t_box_y, names);
t_box = noone;
update_desc();

draw_set_font(fText);
line_height = string_height("A");

function _delete() {
	ds_queue_enqueue(oShopMenu.basura, t_box);
	ds_queue_enqueue(oShopMenu.basura, c_box);
	ds_queue_enqueue(oShopMenu.basura, self);
}

function update_desc() {
	ds_queue_enqueue(oShopMenu.basura, t_box);
	if (c_box.cursor == 0) {
		return;
	}
	t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, 1, stock[c_box.cursor - 1].description, 0);
}