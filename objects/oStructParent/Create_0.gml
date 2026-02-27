// map of objects
map = [];

// chest prototype
chest = noone;

function set_chest() {
	chest = instance_create_layer(0, 0, "Instances", oChest);	
}

function add_obj(_x, _y, index) {
	var object = {
		index: index,
		_x: _x,
		_y: _y,
	};
	array_push(map, object);
}

function initialize(recreate) {
	var len = array_length(map);
	var stateful_obj = [];
	var has_chest = (chest != noone);
	// create objects
	for (var i = 0; i < len; i ++) {
		var inst = instance_create_layer(x + map[i]._x, y + map[i]._y, "Instances", map[i].index);
		switch(map[i].index) {
			case oChest:
				if (has_chest) {
					inst.loot = chest.loot;	// pass loot
				}
				array_push(stateful_obj, inst);
		}
	}
	if (has_chest) {
		instance_destroy(chest);
	}
	len = array_length(stateful_obj);
	if (len < 1) {
		instance_destroy();
		return;
	}
	// set up state variables
	var struct_index = global.Interface.Desert.get_next_struct_state();
	for (var i = 0; i < len; i ++) {
		stateful_obj[i].struct_index = struct_index;
		stateful_obj[i].state_index = i;
		if (!recreate) {
			switch(stateful_obj[i].object_index) { // add default state
				case oChest:
					array_push(global.Interface.Desert.struct_state[struct_index], false);
			}
		}
		stateful_obj[i].initialize();
	}
	instance_destroy();
}