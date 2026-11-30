data = {};

sign_index = -1;

function next_sign() {
	var len = array_length(data.signs);
	
	if (len == 0) {
		array_push(data.signs, "default");
		
		len ++;
	}
	
	sign_index ++;
	
	return clamp(sign_index, 0, len - 1);
}

function initialize(recreate) {
	// create objects
	var len = array_length(data.map);
	var stateful_obj = [];
	for (var i = 0; i < len; i ++) {
		var cur = data.map[i];
		var index = asset_get_index(cur.id);
		
		var inst = instance_create_layer(x + cur.x, y + cur.y, "Instances", index);
		if (object_is_ancestor(index, oStructStateParent)) {
			if (index == oChest) {
				inst.loot = array_concat(inst.loot, data.loot);
			}
			
			array_push(stateful_obj, inst);
			continue;
		}
		if (index == oSign) {
			inst.key = data.signs[next_sign()];
		}
	}
	//chest_destroy();
	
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
	
	if (data.safe) {
		// size sprite
		image_xscale = data.width / sprite_get_width(sprite_index);
		image_yscale = data.height / sprite_get_height(sprite_index);
		
		return;
	}
	
	instance_destroy();
}