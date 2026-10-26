instances = [];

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
		for (var j = 0; j < bot_no; j ++) {
			var name = ini_read_string(section, "bot_" + string(j), "");
			if (name == "") {
				continue;	
			}
			check = true;
			array_push(move_in, name);
			// register this bot as seen
			var _bot =  global.Bots[$ move_in[i]];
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
	
	global.Items.lost_item.description = string_replace_all(lost_item_description, "%", name);
}

global.Interface.Clock.add_listener(object_index);

// DIAG_MORALE
morale_dialogue = [
	[ // dire
		[["You REALLY shouldn't bother people like this.", 2, 1]],
		[["Happiness seems like a distant memory now.", 2, 0]],
		[["I long for the days before you were around.", 2, 0]],
		[["I want to leave this place,^ but I just don't know where I could go.", 2, 1]],
		[["I believe we should start turning people away.^ It's not nice but,^ honestly,^ what do we have to offer them?", 2, 0]],
		[["Have you been able to sleep lately?", 2, 1]],
		[["...", 4, 0]],
	],
	[ // bad
		[["Are you a tourist?", 2, 0]],
		[["I am worried about our future...", 2, 0]],
		[["Some people have no consideration for others,^ do they?", 2, 0]],
		[["I had a nightmare last night.", 2 , 1]],
		[["I'm sorry,^ have we met before?", 2, 0]],
		[["My friend hangs around some bad people.", 2, 0], ["You didn't hear that from me though.", 2, 2]],
		[["I can't keep asking Dorian for batteries everyday, can I?^ Please let things get better soon.", 2, 0]],
		[["You ever notice how...^ Hm...^ Nevermind.^ I lost my train of thought.", 2, 0]],
		[["As it turns out,^ I am capable inaction in the face of danger.", 2, 0]],
	],
	[ // okay
		[["I have never seen a robot with hair.^ Wow.", 2, 2]],
		[["Are you with the treasurehunters guild?", 2, 0]],
		[["I've heard many stories of great treasures found in the desert.^ I find them hard to believe.", 2, 0]],
		[["The solar farm powers our community.^ I don't think people thank Dorian enough,^ though.", 2, 0]],
		[["Nice to meet you!", 2, 0]],
		[["Some people are optimists,^ others are pessimists.^ Oh,^ me?^ I am actually a narcissist.", 2, 0]],
		[["We can't help repeating ourselves sometimes.", 2, 0]],
		[["I like to watch the sunset.", 2, 0], ["Sorry,^ are you more of a moon person?", 2, 0]],
		[["As time passes, our solar panels degrade and eventually need maintenance.", 2, 0]],
	],
	[ // good
		[["Can I have hair like yours?", 2, 0]],
		[["The head of treasurehunters guild has been away for quite a while.", 2, 0]],
		[["Do you really think its true that Earth is billions of years old?", 2, 0]],
		[["How dangerous is it out there?", 2, 0]],
		[["So what if others think I am somehow defective?^ I know myself.", 2, 2]],
		[["Fishing is such a thrill,^ there's all sorts of garbage in the lagoon!", 2, 2]],
		[["It's a good day for a stroll,^ don't you think?", 2, 2]],
		[["I met the silliest robot the other day...^ Don't get me started on them.", 2, 2]],
	]
];

// DIAG_TIME
time_dialogue = [
	[ // dusk
		[["It's scary at this hour,^ no?", 2, 2]],
		[["Sometimes things don't go according to plan.^ That's okay.", 2, 0]],
	],
	[ // dawn
		[["They say the early job gets the RAM.", 2, 2]],
		[["Good morning!", 2, 0]],
		[["Any plans for today?", 2, 0]],
	],
	[ // day
		[["The sun shines brightest during the day?", 2, 2]],
		[["I hope your day goes by nicely.", 2, 0]],
	],
	[ // night
		[["The stars inspire me.", 2, 2]],
		[["This is the perfect time to be outside.", 2, 0]],
	],
];

TIME_THRES = [5, 9, 17, 24];

// DIAG_FISHER
fisher_dialogue = [
	[["I am a fisher-bot!", 2, 0]],
	[["Hey,^ see you this Sunday at the lagoon!^ That's when we fisher-bots host our fishing tournament.", 2, 2]],
	[["I often dream of a trout swimming in a river...^^^ Except those don't exist in our world.^ Haha...^^^ ?", 2, 0]],
	[["I think the fishing tournament should start^ way earlier than 8!^ Some of us are 24^ hour^ fishers??", 2, 1]],
];

/*
lore_dialogue = [
	[["Lore 1", 2, 0]],
	[["Lore 2", 2, 0]],
	[["Lore 3", 2, 0]],
	[["Lore 4", 2, 0]],
];
*/
// DIAG_NAME
name_dialogue = [
	[["No one suspected % to win.^ That's me,^ I am %.", 2, 2]],
	[["Hi,^ my name is %.^ Nice to meet you.", 2, 2]],
	[["I am a robot named %,^ I am proud of this name.", 2, 0]]
];

// DESC_LOST_ITEM
lost_item_description = "There's a note on the back; \"belongs to %.\"";

// DIAG_LOST_ITEM
lost_item_dialogue = [
	[["Omigosh thank you for finding this.^ I thought it was lost forever.", 2, 0]],
	[["Thanks!^ Please don't tell anyone that this belongs to me.^ Well it actually belongs to a friend.^ But don't tell anyone that it's theirs.", 2, 0]],
];

// called by bots in talk function, get dialogue line for this bot
// TODO: make array lengths variables as they do not change in runtime
function get_dialogue(name) {
	boost_morale(talk_morale_boost);
	
	var bot = global.Bots[$ name];
	
	// if morale is good or better, 5 % chance of lore advance
	
	// if fisher, morale and fishing 50 / 50
	
	// if name and reserve, 50 / 50
	
	/*
	var days_since_lore = global.data.Time.days_passed - global.data.Progress.last_lore_day;
	
	if (morale > 2 && days_since_lore > 0 && random_range(0, 1) <= .05) {
		update_lore_text(days_since_lore);
		return lore_dialogue[global.data.Progress.lore_text];
	}
	*/
	
	var buckets = [2/3, 1/6, 1/6];
	
	var r_i = scr_random_index(buckets);
	
	switch(r_i) {
		case 0:
			if (bot.fisher && random_range(0, 1) <= 0.5) {
				var len = array_length(fisher_dialogue);
				var r = round(random_range(0, len - 1))
				return fisher_dialogue[r];
			}
		
			var len = array_length(morale_dialogue[morale]);
			var r = round(random_range(0, len - 1));
			return morale_dialogue[morale][r];
		case 1:
			var hour = floor(global.clock_vars.minutes / 60);
			
			var i = 0;
			
			while (i < 4) {
				if (hour < TIME_THRES[i]) {
					break;	
				}
				
				i ++;
			}
			
			var arr = time_dialogue[clamp(i, 0, 3)];
			var len = array_length(arr);
			var r = round(random_range(0, len - 1));
			
			return arr[r];
		case 2:
			if (morale > 2 && random_range(0, 1) <= 0.5) {
				var check = get_reserve_gift();
				
				if (check != false) {
					global.data.Reserve[$ check[0]] -= check[1];
					global.data.Resources[$ check[0]] += check[1];
					
					return [["Here,^ have " + string(check[1]) + " " + check[0] + "(s).", 2, 2]];
				}
			}
			
			var len = array_length(name_dialogue);
			var r = round(random_range(0, len - 1));
				
			var dialogue = [];
			dialogue = array_concat(dialogue, name_dialogue[r]);
			
			var d_len = array_length(dialogue);
			for (var i = 0; i < d_len; i ++) {
				var line = dialogue[i];
				line[0] = string_replace_all(line[0], "%", bot.name);
			}
				
			return dialogue;
	}
}

/*
lore_decrement_span = 7;
lore_increment_span = 5;
*/

function update_lore_text(delta) {
	/*
	// set last lore day, determine whether we increment or decrement lore
	global.data.Progress.last_lore_day = global.data.Time.days_passed;
	
	if (delta >= lore_decrement_span) {
		global.data.Progress.lore_text --;
	}
	
	if (delta <= lore_increment_span) {
		global.data.Progress.lore_text ++;
	}
	
	global.data.Progress.lore_text = clamp(global.data.Progress.lore_text, 0, array_length(lore_dialogue) - 1);
	*/
	return;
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