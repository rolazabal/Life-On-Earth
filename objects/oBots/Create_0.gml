instances = [];

FILE_DIAG = "BOTS";
global.Interface.Dialogue.load_diag(FILE_DIAG);
function fetch_diag(key) {
	return global.Interface.Dialogue.get_diag(FILE_DIAG, key);	
}

update_queue = ds_queue_create();

show_bots = true;

move_in_queue = ds_queue_create();

morale_levels = 4;
morale = morale_levels - 1;

item = noone; // lost item instance in town

morale_daily_allowance = 1;
morale_allowance = morale_daily_allowance;
talk_morale_boost = .1;
build_morale_boost = .5;
repair_morale_bost = .25;
return_lost_item_morale_boost = .25;

function boost_morale(amount) {
	var n_allowance = clamp(morale_allowance - amount, 0, morale_daily_allowance);
	
	morale = clamp(morale + (morale_allowance - n_allowance), 0, morale_levels - 1);
	
	morale_allowance = n_allowance;
}

function create_instance(_name) {
	var instance = {
		name: _name,
		_id: instance_create_layer(0, 0, "Instances", oBot)
	}
	array_push(instances, instance);
	var bot = global.Bots[$ _name];
	instance._id.appear(bot);
}

function process_updates() {
	while(!ds_queue_empty(update_queue)) {
		var update = ds_queue_dequeue(update_queue);
		var index = get_index(instances, update.name);
		if (update.active) {
			if (index != -1) {
				continue;
			}
			create_instance(update.name);
		} else {
			if (index == -1) {
				continue;	
			}
			var instance = instances[index];
			array_delete(instances, index, 1);
			instance._id.disappear();
		}
	}
}

function set_state(index, isActive) {
	var entry = global.data.Cluster.bots[index];
	entry.active = isActive;
	var update = {
		name: entry.bot.name,
		active: isActive,
	};
	ds_queue_enqueue(update_queue, update);
}

// get index of bot in either instances, bots, or grave array, by name
function get_index(array, name) {
	var ret = -1;
	var len = array_length(array);
	var i = 0;
	while (i < len) {
		var cur = array[i];
		if ((struct_exists(cur, "name") && cur.name == name) || (!struct_exists(cur, "name") && cur.bot.name == name)) {
			ret = i;
			break;
		}
		i++;
	}
	return ret;
}

function show() {
	show_bots = true;
	var len = array_length(global.data.Cluster.bots);
	for (var i = 0; i < len; i ++) {
		var cur = global.data.Cluster.bots[i];
		if (!cur.active) {
			continue;	
		}
		create_instance(cur.bot.name);
	}
}

function hide() {
	show_bots = false;
	while (array_length(instances) > 0) {
		var instance = array_pop(instances);
		instance_destroy(instance._id);
	}
}

function death() {
	// check if there are bots
	var len = array_length(global.data.Cluster.bots);
	if (len < 1) {
		return;	
	}
	// calculate death chance
	var death_chance = 0;
	var pct = oGame.get_battery_pct();
	if (pct <= .75) {
		death_chance = (1 - pct) - .25;	
	}
	if (pct <= .25) {
		death_chance = (1 - pct) * 2 - 1;
	}
	show_debug_message(string(death_chance));
	// roll for death
	var r = random_range(0, 1);
	if (death_chance < r) {
		return;
	}
	// roll for bot
	r = round(random_range(0, len - 1));
	// remove bot and add grave
	bury_bot(r);
}

function bury_bot(index) {
	// in case instance is active, deactivate it
	set_state(index, false);
	
	var _bot = global.data.Cluster.bots[index].bot;
	array_delete(global.data.Cluster.bots, index, 1);
	var grave = {
		bot: _bot,
		type: round(random_range(0, sprite_get_number(sTomb) - 1)),
		day: global.data.Time.days_passed
	};
	array_push(global.data.Cluster.grave, grave);
}

function move_in() {
	var number = array_length(global.data.Cluster.bots) + array_length(global.data.Cluster.grave);
	if (MAX_POPULATION < number) {
		return;	
	}
	// select bots at random
	var count = round(random_range(1, 4));
	var selected = [];
	var names = struct_get_names(global.Bots);
	var len = array_length(names);
	var max_tries = 3;
	var tries = max_tries;
	while (count > 0 && tries > 0) {
		var r = round(random_range(0, len - 1));
		var bot = global.Bots[$ names[r]];
		if (!bot.seen) {
			tries = max_tries;
			array_push(selected, bot.name);
			count --;
		} else {
			tries --;	
		}
	}
	// add selected bots
	len = array_length(selected);
	if (len < 1) {
		return;	
	}
	for (var i = 0; i < len; i ++) {
		var _bot =  global.Bots[$ selected[i]];
		_bot.seen = true;
		var entry = {
			bot: _bot,
			active: false
		};
		array_push(global.data.Cluster.bots, entry);
	}
	// queue move in
	ds_queue_enqueue(move_in_queue, selected);
}

function save() {
	ini_open(SAVE_FILE);
	// morale
	ini_write_real("Cluster", "morale", morale);
	ini_write_real("Cluster", "morale_allowance", morale_allowance);
	// save queued move ins
	var dummy_q = ds_queue_create();
	ds_queue_copy(dummy_q, move_in_queue);
	var number = ds_queue_size(dummy_q);
	// write number
	ini_write_real("MoveIn", "number", number);
	var i = 0;
	while(!ds_queue_empty(dummy_q)) {
		var move_in = ds_queue_dequeue(dummy_q);
		number = array_length(move_in);
		// write move in data
		var section = "MoveIn_" + string(i);
		ini_write_real(section, "bot_no", number);
		for (var j = 0; j < number; j ++) {
			var name = move_in[j];
			// write name
			ini_write_string(section, "bot_" + string(j), name);
		}
		i ++;
	}
}

function load() {
	// load saved move ins
	if (!file_exists(SAVE_FILE)) {
		return;	
	}
	
	ini_open(SAVE_FILE);
	
	// morale
	morale = ini_read_real("Cluster", "morale", 0);
	morale_allowance = ini_read_real("Cluster", "morale_allowance", morale_daily_allowance);
	
	// move ins
	var number = ini_read_real("MoveIn", "number", 0);
	for (var i = 0; i < number; i ++) {
		var section = "MoveIn_" + string(i);
		var bot_no = ini_read_real(section, "bot_no", 0);
		var move_in = [];
		var check = false;
		var len = 0;
		for (var j = 0; j < bot_no; j ++) {
			var name = ini_read_string(section, "bot_" + string(j), "");
			if (name == "") {
				continue;	
			}
			check = true;
			array_push(move_in, name);
			// register this bot as seen
			var _bot =  global.Bots[$ move_in[len ++]];
			_bot.seen = true;
		}
		if (!check) {
			continue;
		}
		ds_queue_enqueue(move_in_queue, move_in);
	}
	
	// lost item
	var lost_item_owner = ini_read_string("Cluster", "lost_item", "");
	
	if (lost_item_owner != "") {
		new_lost_item(lost_item_owner);
	}
	
	ini_close();
	
	register_bots();
}

function register_bots() {
	var proc = function(array) {
		var len = array_length(array);
		for (var i = 0; i < len; i ++) {
			var bot = array[i].bot;
			global.Bots[$ bot.name].seen = true;
		}
	};
	proc(global.data.Cluster.bots);
	proc(global.data.Cluster.grave);
}

lost_item_chance = 0.5;
lost_item_check_no = 30;
lost_item_check = lost_item_check_no;

function clock_update(isNewDay) {
	if (isNewDay) {
		morale_allowance = morale_daily_allowance;	
	}	
	
	var b_len = array_length(global.data.Cluster.bots);

	if (global.data.Cluster.lost_item != noone || b_len < 1) {
		return;
	}
	
	// roll for lost item every check_no minutes
	if (lost_item_check != 0) {
		lost_item_check --;
		return;	
	}
	
	lost_item_check = lost_item_check_no;
	
	var r = random_range(0, 1);

	if (r > lost_item_chance) {
		show_debug_message(string(r) + " -> no lost item");
		return;
	}
	
	show_debug_message(string(r) + " -> yes lost item!!");
	
	r = round(random_range(0, b_len - 1));
	var bot = global.data.Cluster.bots[r].bot;
	new_lost_item(bot.name);
}

function init_random_bots() {
	var names = struct_get_names(global.Bots);
	var len = array_length(names);
	var b_indexes = [];
	for (var i = 0; i < 4; i ++) {
		var index = round(random_range(0, len - 1));
		while (array_contains(b_indexes, index)) {
			index = round(random_range(0, len - 1));
		}
		
		array_push(b_indexes, index);
		var _bot = global.Bots[$ names[index]];
		_bot.seen = true;
		var entry = {
			bot: _bot,
			active: false
		};
		array_push(global.data.Cluster.bots, entry);
	}	
}

function new_lost_item(name) {	
	global.data.Cluster.lost_item = name;
	
	global.Items.lost_item.description = string_replace_all(global.Items.lost_item.special_description, "%", name);
}

global.Interface.Clock.add_listener(object_index);

TIME_THRES = [5, 9, 17, 24];

// called by bots in talk function, get dialogue line for this bot
function get_dialogue(name) {
	boost_morale(talk_morale_boost);
	
	var bot = global.Bots[$ name];
	
	var buckets = [2/3, 1/6, 1/6];
	
	var r_i = scr_random_index(buckets);
	
	switch(r_i) {
		case 0:
			if (bot.fisher && random_range(0, 1) <= 0.5) {
				var diag = fetch_diag("fisher");
				
				var len = array_length(diag);
				//var len = array_length(fisher_dialogue);
				var r = round(random_range(0, len - 1))
				//return fisher_dialogue[r];
				return diag[r];
			}
			
			var diag = fetch_diag("morale");
			diag = diag[morale];
		
			var len = array_length(diag);
			//var len = array_length(morale_dialogue[morale]);
			var r = round(random_range(0, len - 1));
			//return morale_dialogue[morale][r];
			return diag[r];
		case 1:
			var hour = floor(global.clock_vars.minutes / 60);
			
			var i = 0;
			
			while (i < 4) {
				if (hour < TIME_THRES[i]) {
					break;	
				}
				
				i ++;
			}
			
			var diag = fetch_diag("time");
			
			//diag = time_dialogue[clamp(i, 0, 3)];
			diag = diag[clamp(i, 0, 3)];
			var len = array_length(diag);
			var r = round(random_range(0, len - 1));
			
			return diag[r];
		case 2:
			if (morale > 2 && random_range(0, 1) <= 0.5) {
				var check = get_reserve_gift();
				
				if (check != false) {
					global.data.Reserve[$ check[0]] -= check[1];
					global.data.Resources[$ check[0]] += check[1];
					
					var diag = fetch_diag("reserve-" + check[0]);
					var len = array_length(diag);
					
					var copy = array_concat([], diag);
					
					for (var i = 0 ; i < len; i ++) {
						var line = copy[i];
						line[0] = string_replace_all(line[0], "%", string(check[1]));
					}
					
					return copy;
				}
			}
			
			var diag = fetch_diag("name");
			
			//var len = array_length(name_dialogue);
			var len = array_length(diag);
			var r = round(random_range(0, len - 1));
				
			var dialogue = array_concat([], diag[r]);
			
			var d_len = array_length(dialogue);
			for (var i = 0; i < d_len; i ++) {
				var line = dialogue[i];
				line[0] = string_replace_all(line[0], "%", bot.name);
			}
				
			return dialogue;
	}
}

/// @desc	returns false if reserve is empty, an array [{string} name of the resource, {real} amount] otherwise
function get_reserve_gift() {
	var names = struct_get_names(global.data.Reserve);
	
	var havers = [];
	
	var i = 0;
	
	repeat (array_length(names)) {
		if (global.data.Reserve[$ names[i]] > 0) {
			array_push(havers, names[i]);
		}
		
		i ++;
	}
	
	var len = array_length(havers);
	
	if (len < 1) {
		return false;
	}
	
	var r = round(random_range(0, len - 1));
	
	var total = global.data.Reserve[$ havers[r]];
	
	var amount = round(random_range(5, 20));
	
	amount = clamp(amount, 0, total);
	
	//global.data.Reserve[$ havers[r]] -= amount;
		
	return [havers[r], amount];	
}

// TODO: make morale update EOD in clock init_day function
RESERVE_MORALE_THRES = 2;

RESERVE_ADD_RANGES = [
	[1, 10],
	[10, 20]
];

function update_reserve() {
	if (morale < RESERVE_MORALE_THRES) {
		return;	
	}
	
	var names = struct_get_names(global.data.Reserve);
	
	repeat (array_length(global.data.Cluster.bots)) {
		var r = round(random_range(0, array_length(names) - 1));
		
		var range = RESERVE_ADD_RANGES[clamp(morale - RESERVE_MORALE_THRES, 0, 1)];
	
		var amount = round(random_range(range[0], range[1]));
	
		global.data.Reserve[$ names[r]] += amount;
	}
}

function update_morale() {
	var bat = global.data.Cluster.battery;
	
	// if battery is charging move morale up
	if (global.Interface.Clock.net_minute_charge > 0) {
		morale = clamp(morale + 1, 0, morale_levels - 1);	
	}
	
	// if battery is below 50%, lerp morale down
	var half = bat.max_charge / 2;
	
	if (bat.charge > half) {
		return;	
	}
	
	var amt = (half - bat.charge) / bat.max_charge;
	
	morale = lerp(morale, 0, amt);
}