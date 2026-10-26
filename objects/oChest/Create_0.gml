event_inherited();

loot = [];
l_len = 0;

function add_loot(item, probability) {
	var prob_item = {
		item: item,
		weight: probability
	}
	array_push(loot, prob_item);
}

function open() {
	var state = get_state();
	if (state) {
		scene_dialogue([["It's an empty chest...", 2, 2]], noone);
		return;
	}
	set_state(true);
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
	scene_chest(prob_item.item);
}

function default_state() {
	return false; // is open	
}

function initialize() {
	image_speed = 0;
	
	var state = get_state();
	
	image_index = state;
	
	if (!state) {
		l_len = array_length(loot);
		
		if (l_len > 0) {
			return;
		}
		
		add_loot(global.Items.batteries, 1);
		
		l_len ++;
	}
}