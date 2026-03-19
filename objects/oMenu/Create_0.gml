options = [
	"Items",
	"Treasure",
	/*
	"Settings",
	"Save",
	*/
	"Exit"
];
panels = [
	oInventoryPanel,
	oTreasurePanel,
	noone,
	noone, //oSavePanel,
	//noone
];

last = array_length(options) - 1;

c_x1 = 0;
c_y1 = 20;
c_x2 = display_get_gui_width() / 4;
c_y2 = display_get_gui_height();

c_box = scr_choice(c_x1, c_y1, c_x2, c_y2, options);

basura = ds_queue_create();

p_x1 = c_x2;
p_y1 = c_y1;
p_x2 = display_get_gui_width();
p_y2 = c_y2;

p_cur = noone;
active = true;

function new_panel(_id) {
	if (p_cur != noone) {
		p_cur._delete();	
	}
	p_cur = instance_create_layer(0, 0, "Persistent", _id);
	p_cur.x1 = p_x1;
	p_cur.y1 = p_y1;
	p_cur.x2 = p_x2;
	p_cur.y2 = p_y2;
}

new_panel(oResourcesPanel);

function activate() {
	active = true;	
}

function deactivate() {
	active = false;
}