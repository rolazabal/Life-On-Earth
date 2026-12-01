STR_TITLE = "Menu";
FNT_TITLE = fItalyText;

options = [
	"Items",
	"Treasure",
	"Settings",
	"Save",
	"Close"
];
panels = [
	oInventoryPanel,
	oTreasurePanel,
	oSettingsPanel,
	oSavePanel,
	noone
];

if (global.DEMO) {
	options = [
		"Items",
		"Treasure",
		"Settings",
		"End demo",
		"Close"
	];
}

last = array_length(options) - 1;

c_x1 = 0;
c_y1 = global.Interface.Hud.height;
c_x2 = global.gWidth / 4;
c_y2 = global.gHeight;

c_box = scr_choice(c_x1, c_y1 + 64 - 10, c_x2, 0, options);

basura = ds_queue_create();

p_x1 = c_x2;
p_y1 = c_y1;
p_x2 = global.gWidth;
p_y2 = c_y2;

p_cur = noone;
active = true;

accent_color = c_dkgrey;

function new_panel(_id) {
	if (instance_exists(p_cur)) {
		p_cur._delete();	
	}
	p_cur = instance_create_layer(0, 0, "Persistent", _id);
	p_cur.menu = id;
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

function _delete() {
	ds_queue_enqueue(basura, c_box);
	instance_destroy();
}

function clear_basura() {
	while (!ds_queue_empty(basura)) {
		var inst = ds_queue_dequeue(basura);
		instance_destroy(inst);
	}	
}