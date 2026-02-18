// partition config
total_area = 200 * 180;
empty_range = [.7, .77];
struct_range = [.7, .80];

// what can generate
resources = [
	{index: oRockBreakable, area: 1},
];
res_len = array_length(resources);
structures = [
	{index: oStruct1, area: 81, weight: 0},
	{index: oStruct2, area: 364, weight: 0}
];
struct_len = array_length(structures);

res_dict = [];

function generate(seed) {
	
	var recreate = (array_length(res_dict) == 0);
	
	random_set_seed(seed);
	
	// remove empty area
	var t_area = total_area - round(random_range(total_area * empty_range[0], total_area * empty_range[1]));
	var alloted_area = round(random_range(t_area * struct_range[0], t_area * struct_range[1]));
	t_area -= alloted_area;
	
	// determine structures
	var structs = [];
	while (alloted_area > structures[0].area) {
		var s_i = round(random_range(0, struct_len - 1));
		var s = structures[s_i];
		array_push(structs, s);
		alloted_area -= s.area;
	}
	
	// add back remainder
	t_area += alloted_area;
	
	// place structures
	while(array_length(structs) != 0) {
		var s = instance_create_layer(100, 100, "Instances", array_pop(structs).index);
		with(s) {
			var s_x = round(random_range(0, room_width));
			var s_y = round(random_range(0, room_height));
			x = s_x;
			y = s_y;
			while(place_meeting(s_x, s_y, oCollisionBox)) {
				s_x = round(random_range(0, room_width));
				s_y = round(random_range(0, room_height));
				x = s_x;
				y = s_y;
			}
		}
	}
	
	// place resources
	var k = 0;
	while(t_area > 0) {
		var r_x = round(random_range(0, room_width));
		var r_y = round(random_range(0, room_height));
		var clob = collision_rectangle(r_x, r_y, r_x + 32 * resources[0].area, r_y + 32 * resources[0].area, oCollisionBox, false, true);
		var attempt = 0;
		while (clob != noone && attempt ++ < 3) {
			r_x = round(random_range(0, room_width));
			r_y = round(random_range(0, room_height));
			clob = collision_rectangle(r_x, r_y, r_x + 32 * resources[0].area, r_y + 32 * resources[0].area, oCollisionBox, false, true);
		}
		t_area -= resources[0].area;
		if (attempt >= 3) {
			continue;
		}
		if (!recreate) {
			if (res_dict[k] > 0) {
				res = instance_create_layer(r_x, r_y, "Instances", resources[0].index);
				res.index = k;
			}
			k ++;
		} else {
			res = instance_create_layer(r_x, r_y, "Instances", resources[0].index);
			res.index = k ++;
			array_push(res_dict, res.max_hp);
		}
	}
	
	// reset RNG
	randomize();
}

function clear() {
	res_dict = [];
}

function save() {
	if (file_exists(DESERT_FILE)) {
		file_delete(DESERT_FILE);	
	}
	ini_open(DESERT_FILE);
	var len = array_length(res_dict);
	ini_write_real("Info", "length", len);
	for (var i = 0; i <	len; i ++) {
			ini_write_real("Resources", string(i), res_dict[i]);
	}
	ini_close();
}

function load() {
	if (!file_exists(DESERT_FILE)) {
		return;	
	}
	ini_open(DESERT_FILE);
	clear();
	var len = ini_read_real("Info", "length", 0);
	for (var i = 0; i < len; i ++) {
		var val = ini_read_real("Resources", string(i), 0);
		array_push(res_dict, val);
	}
	ini_close();
}