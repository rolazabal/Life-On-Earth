struct_index = 0;
state_index = 0;

loot = [];
l_len = 0;

function add_loot(item, weight) {
	var prob_item = {
		item: item,
		weight: weight
	}
	array_push(loot, prob_item);
}

function open() {
	var state = global.Interface.Desert.get_state(struct_index, state_index);
	if (state) {
		scene_dialogue([["It's been opened...", 2, 2]], noone);
		return;
	}
	global.Interface.Desert.set_state(struct_index, state_index, !state);
	image_index = !state;
	// roll for loot
	var r = random_range(0, 1);
	var w_pct = 0;
	var i = 0;
	while (i < l_len) {
		w_pct += loot[i].weight;
		if (r <= w_pct) {
			break;
		}
		i ++;
	}
	var prob_item = loot[i];
	// chest cutscene
	scene_dialogue([["You found " + prob_item.item.name + " inside!", 2, 0]], noone);
}

function initialize() {
	image_speed = 0;
	var state = global.Interface.Desert.get_state(struct_index, state_index);
	image_index = state;
	if (!state) {
		l_len = array_length(loot);
		if (l_len < 1) {
			add_loot(global.Items.batteries, 1);
			l_len ++;
		}
	}
}