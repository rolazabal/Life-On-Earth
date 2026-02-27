seed = 0;
day = -7;

// material definitions
Resources = [
	{
		type: {
			sprite: sRock,
			material: oMaterialRock,
			sfx: sfxHitRock,
			max_hp: 3,
			yeild: 1
		},
		weight: .4,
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
		weight: .2,
		area: 1,
	},
	{
		type: {
			sprite: sPlastic,
			material: oMaterialPlastic,
			sfx: sfxHitRock,
			max_hp: 5,
			yeild: 2
		},
		weight: .4,
		area: 2.625,
	}
];
r_len = array_length(Resources);

// partition config
total_area = 200 * 180;
empty_range = [.7, .77];
struct_range = [.7, .80];

// what can generate
structures = [
	{index: oStruct1, area: 81, weight: 0},
	{index: oStruct2, area: 364, weight: 0}
];
struct_len = array_length(structures);

res_dict = [];
struct_state = [];
struct_state_index = -1;

function generate() {
	
	var diff = global.data.Time.days_passed - day;
	if (diff > 6) {
		clear();
		seed = random(10000);
		day = global.data.Time.days_passed;
	}
	
	var d_len = array_length(res_dict);
	var recreate = (d_len != 0);
	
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
	struct_state_index = -1;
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
		s.initialize(recreate);
	}
	
	// place resources
	var k = 0;
	while(t_area > 0 && (!recreate || k < d_len)) {
		// roll resource type
		var r = random_range(0, 1);
		var res_i = r_len - 1;
		var w_pct = 1 - Resources[res_i].weight;
		// place r inside resource percent 'bucket'
		while (res_i > 0 && r < w_pct) {
			w_pct -= Resources[-- res_i].weight;
		}
		var resource = Resources[res_i];
		// place resource in map
		var width = sprite_get_width(resource.type.sprite);
		var height = sprite_get_height(resource.type.sprite);
		var r_x = round(random_range(0, room_width));
		var r_y = round(random_range(0, room_height));
		var clob = collision_rectangle(r_x, r_y, r_x + width, r_y + height, oCollisionBox, false, true);
		var attempt = 0;
		while (clob != noone && attempt ++ < 3) {
			r_x = round(random_range(0, room_width));
			r_y = round(random_range(0, room_height));
			clob = collision_rectangle(r_x, r_y, r_x + width, r_y + height, oCollisionBox, false, true);
		}
		t_area -= resource.area;
		if (attempt >= 3) {
			continue;
		}
		if (!recreate) {
			array_push(res_dict, resource.type.max_hp);
		}
		var res = instance_create_layer(r_x, r_y, "Instances", oResource);
		res.type = resource.type;
		res.index = k ++;
		res.initialize();
	}
	
	// reset RNG
	randomize();
}

function clear() {
	res_dict = [];
	struct_state = [];
}

function get_next_struct_state() {
	struct_state_index ++;
	var len = array_length(struct_state);
	if (struct_state_index == len) {
		array_push(struct_state, []);
	}
	return struct_state_index;	
}

function get_state(struct_index, state_index) {
	return struct_state[struct_index][state_index];	
}

function set_state(struct_index, state_index, value) {
	struct_state[struct_index][state_index] = value;	
}

function save() {
	if (file_exists(DESERT_FILE)) {
		file_delete(DESERT_FILE);	
	}
	ini_open(DESERT_FILE);
	var len = array_length(res_dict);
	ini_write_real("Info", "length", len);
	ini_write_real("Info", "day", day);
	ini_write_real("Info", "seed", seed);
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
	day = ini_read_real("Info", "day", -1);
	seed = ini_read_real("Info", "seed", -1);
	if (global.data.Time.days_passed - day < 7 && seed != -1) {
		for (var i = 0; i < len; i ++) {
			var val = ini_read_real("Resources", string(i), 0);
			array_push(res_dict, val);
		}
	}
	ini_close();
}