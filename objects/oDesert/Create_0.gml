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
		weight: 1,
	},
	{
		type: {
			sprite: sMetal,
			material: oMaterialRock,
			sfx: sfxHitMetal,
			max_hp: 4,
			yeild: 0.75
		},
		weight: 1,
	},
	{
		type: {
			sprite: sRock,
			material: oMaterialRock,
			sfx: sfxHitRock,
			max_hp: 5,
			yeild: 2
		},
		weight: 1,
	}
];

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
	while(t_area > 0 && (!recreate || k < d_len)) {
		// roll resource type
		var r_i = round(random_range(0, 2));
		var type = Resources[r_i].type;
		
		var r_x = round(random_range(0, room_width));
		var r_y = round(random_range(0, room_height));
		var clob = collision_rectangle(r_x, r_y, r_x + 32, r_y + 32, oCollisionBox, false, true);
		var attempt = 0;
		while (clob != noone && attempt ++ < 3) {
			r_x = round(random_range(0, room_width));
			r_y = round(random_range(0, room_height));
			clob = collision_rectangle(r_x, r_y, r_x + 32, r_y + 32, oCollisionBox, false, true);
		}
		t_area -= 1;
		if (attempt >= 3) {
			continue;
		}
		if (recreate) {
			if (res_dict[k] > 0) {
				var res = instance_create_layer(r_x, r_y, "Instances", oResource);
				res.type = type;
				res.index = k;
			}
			k ++;
		} else {
			var res = instance_create_layer(r_x, r_y, "Instances", oResource);
			res.type = type;
			res.index = k ++;
			array_push(res_dict, type.max_hp);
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