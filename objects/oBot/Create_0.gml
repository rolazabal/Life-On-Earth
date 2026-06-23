image_speed = 0;

States = {
	Active: 0,
	Frozen: 1,
	Dissapearing: 2,
	Appearing: 3,
};
state = States.Active;

index = -1;
bot = noone;

// movement
dir = global.Directions.S;
subp = 16;

x_spd = 0;
y_spd = 0;
x_subspd = 0;
y_subspd = 0;

patt = noone;

// distance counter
distance = 0;

// bounding box
b_x1 = 0;
b_y1 = 0;
b_x2 = 0;
b_y2 = 0;

function move_char(move_dir, move_distance) {
	if (state != States.Active) {
		return;	
	}
	dir = move_dir;
	distance = move_distance;
}

function apply_spd(d) {
	x_tot = round(lengthdir_x(patt.spd, d)) + x_subspd;
	x_subspd = x_tot % subp;
	x_spd = (x_tot - x_subspd) / subp;
	nx = x + x_spd;
	inst = collision_rectangle(nx + b_x1, y + b_y1, nx + b_x2, y + b_y2, oCollisionBox, false, true);
	if (inst != noone) {
		x_spd = 0;
		x_subspd = x_spd;
	}
	y_tot = round(lengthdir_y(patt.spd, d)) + y_subspd;
	y_subspd = y_tot % subp;
	y_spd = (y_tot - y_subspd) / subp;
	ny = y + y_spd;
	inst = collision_rectangle(x + b_x1, ny + b_y1, x + b_x2, ny + b_y2, oCollisionBox, false, true);
	if (inst != noone) {
		y_spd = 0;
		y_subspd = y_spd;
	}
	x += x_spd;
	y += y_spd;
	return point_distance(0, 0, x_spd, y_spd);
}

fade_steps = 30;

function disappear() {
	state = States.Dissapearing;
	alarm[1] = fade_steps;
}

function appear(_type) {
	bot = _type;
	patt = bot.walk_pattern;
	sprite_index = bot.sprite;
	var y_off = sprite_get_yoffset(sprite_index);
	b_x1 = sprite_get_bbox_left(sprite_index);
	b_y1 = sprite_get_bbox_top(sprite_index) - y_off;
	b_x2 = sprite_get_bbox_right(sprite_index);
	b_y2 = sprite_get_bbox_bottom(sprite_index) - y_off;
	find_place();
	state = States.Appearing;
	alarm[1] = fade_steps;
	alarm[0] = round(random_range(patt.t_range[0] * 60, patt.t_range[1] * 60));
}

function talk() {
	if (state != States.Active) {
		exit;	
	}
	
	var dialogue = [];
	
	// check for lost item
	if (global.data.Cluster.lost_item != noone
	&& global.data.Cluster.lost_item == bot.name
	&& array_contains(global.data.Inventory, global.Items.lost_item)) {
		/*
		global.data.Cluster.lost_item = noone;
		
		var index = array_get_index(global.data.Inventory, global.Items.lost_item);
		array_delete(global.data.Inventory, index, 1);
		*/
		global.Interface.Game.return_lost_item();
		
		var r = round(random_range(0, array_length(global.Interface.Bots.lost_item_dialogue) - 1));
		dialogue = array_concat(dialogue, global.Interface.Bots.lost_item_dialogue[r]);
	}
	
	dialogue = array_concat(dialogue, global.Interface.Bots.get_dialogue(bot.name));

	scene_dialogue(dialogue, self);
}

function activate() {
	state = States.Active;	
}

function deactivate() {
	state = States.Frozen;
}

function find_place() {
	var tries = 3;
	x = round(random_range(64, room_width - 64 * 2));
	y = round(random_range(64, room_height - 64* 2));
	while (tries > 0 && collision_rectangle(x + b_x1, y + b_y1, x + b_x2, y + b_y2, oCollisionBox, false, true) != noone) {
		x = round(random_range(64, room_width - 64 * 2));
		y = round(random_range(64, room_height - 64* 2));
		tries --;
	}
}