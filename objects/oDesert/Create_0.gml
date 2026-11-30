lifespan = 4;

seed = 0;
day = -lifespan;

// material definitions
resources = [
	{
		type: {
			sprite: sRock,
			material: oMaterialRock,
			sfx: sfxHitRock,
			max_hp: 3,
			yeild: 1
		},
		area: 1,
	},
	{
		type: {
			sprite: sMetal,
			material: oMaterialMetal,
			sfx: sfxHitMetal,
			max_hp: 4,
			yeild: 0.75
		},
		area: 1,
	},
	{
		type: {
			sprite: sPlastic,
			material: oMaterialPlastic,
			sfx: sfxHitPlastic,
			max_hp: 5,
			yeild: 2
		},
		area: 2.625,
	}
];
res_prob = [.4, .2, .4];
r_len = array_length(resources);

// partition config
empty_range = [.5, .6];
struct_range = [.4, .5];

// structures
base_structures = [
	{weight: 2, singleton: false, file: "struct_oil1"},
	{weight: .25, singleton: false, file: "struct_oasis1"},
	{weight: 3, singleton: false, file: "struct_oasis2"},
	{weight: .25, singleton: false, file: "struct_oasis3"},
	{weight: 3, singleton: false, file: "struct_oasis4"},
	{weight: 2, singleton: false, file: "struct_oasis5"},
	{weight: 2, singleton: false, file: "struct_oasis6"},
];
b_len = array_length(base_structures);

other_structures = [
	{weight: 1, singleton: true, file: "struct_ruins"},
	{weight: 1, singleton: true, file: "struct_farm1"},
	{weight: 1, singleton: true, file: "struct_hold1"},
	{weight: 1, singleton: true, file: "struct_farm2"},
	{weight: 1, singleton: true, file: "struct_hold2"},
	{weight: .5, singleton: true, file: "struct_farm3"},
	{weight: 1, singleton: true, file: "struct_hold3"},
	{weight: 2, singleton: false, file: "struct_post1"},
	{weight: 1.25, singleton: false, file: "struct_post2"},
	{weight: 1.25, singleton: false, file: "struct_post3"},
	{weight: .25, singleton: true, file: "struct_desert_trader"},
	{weight: 2, singleton: false, file: "struct_shrine1"},
	{weight: 2, singleton: false, file: "struct_shrine2"},
	{weight: 2, singleton: false, file: "struct_shrine3"},
	{weight: 2, singleton: false, file: "struct_shrine4"},
	{weight: 3, singleton: false, file: "struct_shrine5"},
	{weight: 1, singleton: false, file: "struct_shrine6"},
	{weight: 1, singleton: false, file: "struct_shrine1"},
	{weight: 1, singleton: false, file: "struct_shrine2"},
	{weight: 1, singleton: false, file: "struct_shrine3"},
	{weight: 1, singleton: false, file: "struct_shrine4"},
	{weight: 2, singleton: false, file: "struct_shrine5"},
	{weight: .5, singleton: false, file: "struct_shrine6"},
];
o_len = array_length(other_structures);

res_dict = []; // resources in spawn order
struct_dict = []; // structures that can generate
struct_state = []; // structure states in spawn order
struct_state_index = -1; // index to spawned struct state

treasures = [];

function new_treasure(_x, _y, struct_index, state_index) {
	var tres = {
		_x: _x,
		_y: _y,
		struct_index: struct_index,
		state_index: state_index
	};
	
	array_push(treasures, tres);	
}

function dict_get_structure(_ind) {
	var index = struct_dict[_ind];
	if (index < b_len) {
		return base_structures[index];
	}
	return other_structures[index - b_len];
}

function clear() {
	res_dict = [];
	struct_state = [];
	treasures = [];
}

NOMAD_THRES = 14;

function process_structures() {
	// this decides which other structures to add to the pool of possible structures for gen
	// add base structures
	struct_dict = [];
	for (var i = 0; i < b_len; i ++) {
		array_push(struct_dict, i);
	}
	
	// conditionally add other structures... very confusing
	var prog = global.data.Progress;
	var _spawn = array_create(o_len, false);
	
	_spawn[0] = true;
	
	// shrines
	_spawn[11] = true;
	_spawn[12] = true;
	_spawn[13] = true;
	_spawn[14] = true;
	_spawn[15] = true;
	_spawn[16] = true;
	
	if (prog.treasure[0] == 2|| debug_states[0]) {
		_spawn[0] = false;
		_spawn[1] = true;
	}
	
	if (prog.treasure[1] == 2 || debug_states[1]) {
		_spawn[1] = false;
		_spawn[2] = true;
		_spawn[3] = true;
	}
	
	if (prog.treasure[2] == 2 || debug_states[2]) {
		_spawn[2] = false;
	}
	
	if (prog.treasure[3] == 2 || debug_states[3]) {
		_spawn[3] = false;
		if (prog.treasure[2] == 2 || debug_states[2]) {
			_spawn[4] = true;
			_spawn[5] = true;
			// posts
			_spawn[7] = true;
			_spawn[8] = true;
		}
	}
	
	if (prog.treasure[4] == 2 || debug_states[4]) {
		_spawn[4] = false;
		_spawn[6] = true;
		// posts
		_spawn[9] = true;
		// lower shrines
		_spawn[11] = false;
		_spawn[12] = false;
		_spawn[13] = false;
		_spawn[14] = false;
		_spawn[15] = false;
		_spawn[16] = false;
		
		_spawn[17] = true;
		_spawn[18] = true;
		_spawn[19] = true;
		_spawn[20] = true;
		_spawn[21] = true;
		_spawn[22] = true;
	}
	
	if (prog.treasure[5] == 2 || debug_states[5]) {
		_spawn[5] = false;	
	}
	
	if (prog.treasure[6] == 2 || debug_states[6]) {
		_spawn[6] = false;	
	}
	
	// check if nomad structure can spawn
	if (global.data.Time.days_passed >= NOMAD_THRES) {
		_spawn[10] = true;
	}
	
	for (var i = 0; i < o_len; i ++) {
		if (_spawn[i]) {
			array_push(struct_dict, b_len + i);
		}
	}
}

function is_valid() {
	return (global.data.Time.days_passed - day) < lifespan;
}

function load_struct_data(file) {
	var filename = working_directory + file + ".txt";
	return scr_read_json_data(filename);
}

function generate() {
	var recreate = is_valid();
	
	if (!recreate) {
		// regenerate
		clear();
		process_structures();
		seed = random(10000);
		day = global.data.Time.days_passed;
	}
	
	random_set_seed(seed);
	
	var block = instance_create_layer(0, 2768, "Instances", oCollisionBox);
	with (block) {
		image_xscale = 6;
		image_yscale = 6;
	}
	
	// remove empty area
	var r_width = room_width;
	var r_height = room_height;
	var total_area = ((r_width - 64) / 32) * ((r_height - 64) / 32);
	var w_area = total_area - random_range(total_area * empty_range[0], total_area * empty_range[1]);
	var alloted_area = random_range(w_area * struct_range[0], w_area * struct_range[1]);
	w_area -= alloted_area;
	
	// get total weight structures
	var struct_len = array_length(struct_dict);
	var probability = [];
	var weight_total = 0;
	for (var i = 0; i < struct_len; i ++) {
		var weight = dict_get_structure(i).weight;
		array_push(probability, weight);
		weight_total += weight;
	}
	
	// calculate probabilites
	for (var i = 0; i < struct_len; i ++) {
		probability[i] /= weight_total;
	}
	
	// decide structures
	var struct_queue = ds_priority_create();
	var data_map = ds_map_create();
	
	// add first treasure struct if it exists in the pool
	for (var i = b_len; i < struct_len; i ++) {
		var index = struct_dict[i];
		
		if (index == b_len) {
			var structure = dict_get_structure(index);
			
			var data = ds_map_find_value(data_map, structure.file);
			
			if (data == undefined) {
				data = load_struct_data(structure.file);
				
				ds_map_add(data_map, structure.file, data);
			}
			
			var area = (data.width / 32) * (data.height / 32);
		
			ds_priority_add(struct_queue, structure, area);
			
			alloted_area -= area;
			
			probability[index] = 0;
		}
	}
	
	var p_len = struct_len;
	
	//var min_area = 1;
	while (alloted_area > 0) {// min_area) {
		var r = scr_random_index(probability);
		
		var structure = dict_get_structure(r);
		
		var data = ds_map_find_value(data_map, structure.file);
			
		if (data == undefined) {
			data = load_struct_data(structure.file);
				
			ds_map_add(data_map, structure.file, data);
		}
			
		var area = (data.width / 32) * (data.height / 32);
		
		ds_priority_add(struct_queue, structure, area);
			
		alloted_area -= area;
		
		if (structure.singleton) {
			struct_len --; // i think this is safe to manipulate here
			
			var dist = probability[r] / struct_len;
			
			// redistribute probabilities
			for (var i = 0; i < p_len; i ++) {
				if (i == r) {
					probability[i] = 0;
					
					continue;
				}
				
				if (probability[i] == 0) {
					// singleton structure already placed, dont add dist
					continue;	
				}
				
				probability[i] += dist;
			}
		}
	}
	
	// add back remainder
	w_area += clamp(alloted_area, 0, abs(alloted_area));
	
	// place structures
	struct_state_index = -1;
	while(!ds_priority_empty(struct_queue)) {
		//var type = array_pop(struct_queue);
		var cur = ds_priority_delete_max(struct_queue);
		
		var inst = instance_create_layer(100, 100, "Instances", oStructureBuilder);
		
		inst.data = ds_map_find_value(data_map, cur.file);
		
		with(inst) {
			var s_x = random_range(0, r_width);
			var s_y = random_range(0, r_height);
			
			var tries = 10;
			
			while(tries > 0 && collision_rectangle(s_x, s_y, s_x + data.width, s_y + data.height, oCollisionBox, false, false) != noone) {
				s_x = random_range(0, r_width);
				s_y = random_range(0, r_height);
				
				tries --;
			}
			
			x = round(s_x);
			y = round(s_y);
		}
		
		inst.initialize(recreate);
	}
	
	ds_priority_destroy(struct_queue);
	ds_map_destroy(data_map);
	
	// place resources
	var d_len = array_length(res_dict);
	var k = 0;
	while(w_area >= 1 && (!recreate || k < d_len)) {
		// roll resource type
		var res_i = scr_random_index(res_prob);
		var resource = resources[res_i];
		// place resource in room
		var width = sprite_get_width(resource.type.sprite);
		var height = sprite_get_height(resource.type.sprite);
		var y_off = sprite_get_yoffset(resource.type.sprite);
		var r_x = 0;
		var r_y = 0;
		var tries = 3;
		while (tries > 0 && collision_rectangle(r_x, r_y + y_off, r_x + width, r_y + height, oCollisionBox, false, true) != noone) {
			r_x = random_range(32, r_width - 64);
			r_y = random_range(32, r_height - 64);
			tries --;
		}
		w_area -= resource.area;
		if (tries == 0) {
			continue;
		}
		if (!recreate) {
			array_push(res_dict, resource.type.max_hp);
		}
		var res = instance_create_layer(round(r_x), round(r_y), "Instances", oResource);
		res.type = resource.type;
		res.index = k ++;
		res.initialize();
	}
	
	instance_destroy(block);
	
	// reset RNG
	randomize();
}

function get_next_struct_state() {
	struct_state_index ++;
	var len = array_length(struct_state);
	if (struct_state_index == len) {
		array_push(struct_state, []);
	}
	return struct_state_index;	
}

function save() {
	if (file_exists(DESERT_FILE)) {
		file_delete(DESERT_FILE);	
	}
	ini_open(DESERT_FILE);
	
	ini_write_string("Info", "version", VER_STR);
	
	ini_write_real("Info", "day", day);
	ini_write_real("Info", "seed", seed);
	
	var len = array_length(res_dict);
	ini_write_real("Info", "res_no", len);
	for (var i = 0; i <	len; i ++) {
		ini_write_real("resources", string(i), res_dict[i]);
	}
	
	len = array_length(struct_dict) - b_len;
	ini_write_real("Info", "struct_no", len);
	for (var i = 0; i < len; i ++) {
		ini_write_real("Info", "struct_" + string(i), struct_dict[b_len + i]);
	}
	
	len = array_length(struct_state);
	ini_write_real("Info", "state_no", len);
	for (var i = 0; i < len; i ++) {
		var section = "State_" + string(i);
		var states = array_length(struct_state[i]);
		ini_write_real(section, "len", states);
		for (var j = 0; j < states; j ++) {
			ini_write_real(section, string(j), struct_state[i][j]);	
		}
	}
	
	len = array_length(treasures);
	ini_write_real("Info", "tres_no", len);
	for (var i = 0; i < len; i ++) {
		var section = "Tres_" + string(i);
		var tres = treasures[i];
		ini_write_real(section, "x", tres._x);
		ini_write_real(section, "y", tres._y);
		ini_write_real(section, "struct", tres.struct_index);
		ini_write_real(section, "state", tres.state_index);
	}
	
	ini_close();
}

function load() {
	if (!file_exists(DESERT_FILE)) {
		return;	
	}
	ini_open(DESERT_FILE);
	
	day = ini_read_real("Info", "day", -1);
	seed = ini_read_real("Info", "seed", -1);

	// load resources
	var r_len = ini_read_real("Info", "res_no", 0);
	if (global.data.Time.days_passed - day < lifespan && seed != -1) {
		for (var i = 0; i < r_len; i ++) {
			var val = ini_read_real("resources", string(i), 0);
			array_push(res_dict, val);
		}
	}
	
	// populate structure dictionary
	// base
	for (var i = 0; i < b_len; i ++) {
		array_push(struct_dict, i);
	}
	// others
	var struct_len = ini_read_real("Info", "struct_no", 0);
	for (var i = 0; i < struct_len; i ++) {
		var index = ini_read_real("Info", "struct_" + string(i), -1);
		if (index == -1) {
			continue;	
		}
		array_push(struct_dict, index);
	}
	
	// load structure states
	var states_len = ini_read_real("Info", "state_no", 0);
	for (var i = 0; i < states_len; i ++) {
		var section = "State_" + string(i);
		var state_len = ini_read_real(section, "len", 0);
		var state_arr = [];
		for (var j = 0; j < state_len; j ++) {
			var state = ini_read_real(section, string(j), -1);
			if (state == -1) {
				continue;	
			}
			array_push(state_arr, state);
		}
		array_push(struct_state, state_arr);
	}
	
	// load treasures
	var tres_len = ini_read_real("Info", "tres_no", 0);
	for (var i = 0; i < tres_len; i ++) {
		var section = "Tres_" + string(i);
		var _x = ini_read_real(section, "x", 0);
		var _y = ini_read_real(section, "y", 0);
		var struct_index = ini_read_real(section, "struct", 0);
		var state_index = ini_read_real(section, "state", 0);
		new_treasure(_x, _y, struct_index, state_index);
	}
	
	ini_close();
}

DEBUG_NUMBER = 7;
spawn_player = false;
debug_states = array_create(DEBUG_NUMBER, false);

function clock_update() {
	if (room == rDesert) {
		return;	
	}
	
	if (!is_valid()) {
		clear();
	}
}