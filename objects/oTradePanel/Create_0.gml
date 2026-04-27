title = "Trade";
x1 = 0;
y1 = global.Interface.Hud.height;
x2 = global.gWidth;
y2 = global.gHeight;

trade_text = "Thank you!^ Hope you enjoy it.";
deny_text = "Looks like you're short on materials.";

stock = [
	global.Items.batteries,
	global.Items.mega_batteries,
	global.Items.bread_crumbs,
	global.Items.hot_juice,
	global.Items.buff_juice,
	global.Items.attract_juice,
	global.Items.invisibility_juice
];

var names = [];
var len = array_length(stock);
//array_push(names, "back");
for (var i = 0; i < len; i ++) {
	array_push(names, stock[i].name);	
}

t_box_y = global.textbox_y1;
cost_box_width = 128;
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
	/*if (c_box.cursor == 0) {
		return;
	}*/
	t_box = scr_text(x1, t_box_y, x2 - cost_box_width, y2, stock[c_box.cursor].description, 1, 0, true, false);
}