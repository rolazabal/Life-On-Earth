States = {
	Select: 0,
	Transition: 3,
	Question: 5,
	Transaction: 6,
	Error: 4 // no active panels
};
state = States.Select;

var lingo = global.control_lingo;
select_tip = lingo.b_button + ": back, " + lingo.a_button + ": repair";

error_text = "You don't have any repairable panels,^ actually.";
question_text = "Which panel do you want to repair?";
transaction_fail_text = "You lack the resources for this repair.";
transaction_text = "Great!^ All fixed!";
no_need_text = "This panel is doing fine right now,^ no need to repair it!";

panels = [];
panel_index = 0;

cursor = noone;

t_x1 = global.textbox_x1;
t_y1 = global.textbox_y1;
t_x2 = global.textbox_x2;
t_y2 = global.textbox_y2;
t_box = noone;

cost = noone;

info_width = 128;
info_x = global.gWidth - info_width;

SPACING = 4;

function fetch_active_panels() {
	panels = [];
	var len = array_length(global.data.Cluster.panels);
	for (var i = 0; i < len; i ++) {
		var cur = global.data.Cluster.panels[i];
		if (cur.active) {
			array_push(panels, cur);	
		}
	}
	return array_length(panels);
}

function return_to_shop() {
	state = States.Transition;
	global.Interface.Bots.show();
	global.Interface.Hud.display_hp();
	room_goto(rWorkshop);
}

function _delete() {
	ds_queue_enqueue(oShopMenu.basura, self);	
}

function select_next_panel(isNext) {
	if (isNext) {
		panel_index = (panel_index + 1) % len;
	} else {
		panel_index -= 1;
		if (panel_index < 0) {
			panel_index = len - 1;
		}
	}
	cost = global.panel_types[panels[panel_index].type].repair_cost;
	global.Interface.Camera.set_target(panels[panel_index]._id);
}

len = fetch_active_panels();
if (len < 1) {
	state = States.Error;
	t_box = scr_dialogue([[error_text, 2, 0]], false);
} else {
	state = States.Question;
	cost = global.panel_types[panels[panel_index].type].repair_cost;
	t_box = scr_dialogue([[question_text, 2, 0]], false);
}