new_game = !file_exists(SAVE_FILE) || global.DEMO;

options = (new_game ?
	["New game", "Guide", "Settings", "Exit"]
: 
	["Continue", "Guide", "New game", "Settings", "Exit"]
);

if (global.DEMO) {
	options = ["Start demo", "Guide", "Settings"];//, "Exit"];
}

States = {
	Select: 0,
	Reset: 1,
	Guide: 2,
	Settings: 3,
};
state = States.Select;

c_x1 = global.gWidth - global.gWidth / 3 + 16;
c_y1 = global.gHeight / 3;
c_x2 = global.gWidth;
c_y2 = 0;// c_y1 * 2 + 32;

confirm_choices = ["Delete all data", "Nevermind"];

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);
c_box2 = noone;

panel = noone;

CONFIRM_BOX_WIDTH = 128 + 32;

basura = ds_queue_create();

accent_color = c_dkgrey;

angle = 0;

function clear_basura() {
	while (!ds_queue_empty(basura)) {
		var inst = ds_queue_dequeue(basura);
		instance_destroy(inst);
	}	
}