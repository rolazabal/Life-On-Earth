States = {
	Greeting: 0,
	Farewell: 1,
	Panel: 2,
}
state = States.Greeting;

text_spd = 2;
text_effect = 0;
greetings = [
	"Hey,^ what can I help you with?",
	"How's it going?",
	"What're you in here for?",
	"What can I start you with?"
];
greet_len = array_length(greetings);
goodbyes = [
	"See ya 'round!",
	"Thanks for visiting!",
	"Your support is everything."
];
bye_len = array_length(goodbyes);
options = [
	"Trade",
	"Build",
	"Move",
	"Repair",
	"Upgrade",
	"Bye!"
];
panels = [
	oTradePanel,
	oBuildPanel,
	oMovePanel,
	oRepairPanel,
	oUpgradePanel,
	noone,
];
opt_len = array_length(options);

choice_width = 96;

t_x1 = global.textbox_x1;
t_y1 = global.textbox_y1;
t_x2 = global.textbox_x2 - choice_width;
t_y2 = global.textbox_y2;

t_box = scr_text(t_x1, t_y1, t_x2, t_y2, greetings[round(random_range(0, greet_len - 1))], text_spd, text_effect, false, true);

c_x1 = t_x2;
c_y1 = t_y1;
c_x2 = t_x2 + choice_width;
c_y2 = t_y2;

c_box = noone;

basura = ds_queue_create();

p_cur = noone;

function new_panel(_id) {
	if (_id == noone) {
		return;	
	}
	if (p_cur != noone) {
		p_cur._delete();	
	}
	p_cur = instance_create_layer(0, 0, "Persistent", _id);
}

function transaction(cost) {
	var c_list = variable_struct_get_names(cost);
	var len = array_length(c_list);
	var new_res = {
		rock: global.data.Resources.rock,
		metal: global.data.Resources.metal,
		plastic: global.data.Resources.plastic
	};
	var can_buy = true;
	for (var i = 0; i < len && can_buy; i ++) {
		var amount = cost[$ c_list[i]];
		new_res[$ c_list[i]] -= amount;
		global.data.Shop.accumulation += amount;
		if (new_res[$ c_list[i]] < 0) {
			can_buy = false;
		}
	}
	if (can_buy) {
		global.data.Resources = new_res;
	}
	return can_buy;
}