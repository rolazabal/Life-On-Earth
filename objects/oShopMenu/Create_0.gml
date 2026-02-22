States = {
	Greeting: 0,
	Farewell: 1,
	Panel: 2,
}
state = States.Greeting;

text_spd = 2;
text_effect = 0;
greetings = [
	"Welcome to my workshop.^ What are you here for?",
];
goodbyes = [
	"Thanks for stopping by!",
];
options = [
	"Trade",
	"Build",
	"Repair",
	"Upgrade",
	"Bye!"
];
panels = [
	oTradePanel,
	oBuildPanel,
	noone,
	noone,
	noone
];

t_x1 = 0;
t_y1 = display_get_gui_height() / 2 + 96;
t_x2 = display_get_gui_width() - 96 * 4;
t_y2 = t_y1 * 2;

t_box = scr_text(t_x1, t_y1, t_x2, t_y2, text_spd, greetings[0], text_effect);

c_x1 = t_x2;
c_y1 = t_y1;
c_x2 = display_get_gui_width();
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