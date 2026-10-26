// map of objects
map = [];

// chest prototype
chest = noone;

//
signs = [];
sign_index = -1;

safe = true;

function set_chest() {
	chest = instance_create_layer(0, 0, "Instances", oChest);	
}

function set_sign(text) {
	array_push(signs, text);	
}

function next_sign() {
	var len = array_length(signs);
	
	if (len == 0) {
		array_push(signs, "I forgot to set the sign text,^ sorry!");
		
		len ++;
	}
	
	var ret = sign_index + 1;
	
	if (ret < len) {
		return ret;	
	}
	
	return sign_index;
}

function chest_set_loot(inst) {
	if (chest == noone) {
		return;	
	}
	
	inst.loot = chest.loot;
}

function chest_destroy() {
	if (chest == noone) {
		return;	
	}
	
	instance_destroy(chest);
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
	// create objects
	var len = array_length(map);
	var stateful_obj = [];
	for (var i = 0; i < len; i ++) {
		var inst = instance_create_layer(x + map[i]._x, y + map[i]._y, "Instances", map[i].index);
		if (object_is_ancestor(map[i].index, oStructStateParent)) {
			if (map[i].index == oChest) {
				chest_set_loot(inst);
			}
			array_push(stateful_obj, inst);
			continue;
		}
		if (map[i].index == oSign) {
			inst.dialogue = [[signs[next_sign()], 2, 0]];
		}
	}
	chest_destroy();
	
	// set up state variables
	len = array_length(stateful_obj);
	
	var struct_index = -1;
	if (len > 0) {
		struct_index = global.Interface.Desert.get_next_struct_state();
	}
	
	for (var i = 0; i < len; i ++) {
		stateful_obj[i].struct_index = struct_index;
		stateful_obj[i].state_index = i;
		if (!recreate) {
			array_push(global.Interface.Desert.struct_state[struct_index], stateful_obj[i].default_state());
		}
		stateful_obj[i].initialize(recreate);
	}
	
	if (safe) {
		return;
	}
	
	instance_destroy();
}