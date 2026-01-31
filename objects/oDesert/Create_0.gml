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
	
	recreate = (array_length(res_dict) == 0);
	
	random_set_seed(seed);
	
	// remove empty area
	t_area = total_area - round(random_range(total_area * empty_range[0], total_area * empty_range[1]));
	alloted_area = round(random_range(t_area * struct_range[0], t_area * struct_range[1]));
	t_area -= alloted_area;
	
	// determine structures
	structs = [];
	while (alloted_area > structures[0].area) {
		s_i = round(random_range(0, struct_len - 1));
		s = structures[s_i];
		array_push(structs, s);
		alloted_area -= s.area;
	}
	
	// add back remainder
	t_area += alloted_area;
	
	// place structures
	while(array_length(structs) != 0) {
		s = instance_create_layer(100, 100, "Instances", array_pop(structs).index);
		with(s) {
			s_x = round(random_range(0, room_width));
			s_y = round(random_range(0, room_height));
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
	k = 0;
	while(t_area > 0) {
		r_x = round(random_range(0, room_width));
		r_y = round(random_range(0, room_height));
		clob = collision_rectangle(r_x, r_y, r_x + 32 * resources[0].area, r_y + 32 * resources[0].area, oCollisionBox, false, true);
		attempt = 0;
		while (clob != noone && attempt ++ < 3) {
			r_x = round(random_range(0, room_width));
			r_y = round(random_range(0, room_height));
			clob = collision_rectangle(r_x, r_y, r_x + 32 * resources[0].area, r_y + 32 * resources[0].area, oCollisionBox, false, true);
		}
		if (attempt < 3) {
			res = instance_create_layer(r_x, r_y, "Instances", resources[0].index);
			if (recreate) { array_push(res_dict, res.max_hp); }
			res.index = k ++;
		}
		t_area -= resources[0].area;
	}
	
	// reset RNG
	randomize();
}

function clear() {
	/*
	instance_activate_layer("Instances");
	with(all) {
		wlist = [oWarp, oPlayer, oDesert, oClock, oGame, oCamera, oWarpScene];
		test = array_get_index(wlist, object_index);
		if (/*layer_has_instance("Instances", object_index) && test == -1) {
			instance_destroy();
		}
	}
	*/
	res_dict = [];
}