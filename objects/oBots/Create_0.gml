instances = [];

update_queue = ds_queue_create();

show_bots = true;

move_in_queue = ds_queue_create();

morale_levels = 4;
morale = morale_levels - 1;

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
	// in case instance is active, deactivate it
	set_state(r, false);
	// remove bot and add grave
	var _bot = global.data.Cluster.bots[r].bot;
	array_delete(global.data.Cluster.bots, r, 1);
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
	// queue cutscene
	ds_queue_enqueue(move_in_queue, selected);
}

function save() {
	ini_open(SAVE_FILE);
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
	if (!file_exists(DESERT_FILE)) {
		return;	
	}
	ini_open(DESERT_FILE);
	
	var number = ini_read_real("MoveIn", "number", 0);
	for (var i = 0; i < number; i ++) {
		var section = "MoveIn_" + string(i);
		var bot_no = ini_read_real(section, "bot_no", 0);
		var move_in = [];
		var check = false;
		for (var j = 0; j < bot_no; j ++) {
			var name = ini_read_real(section, "bot_" + string(j), "");
			if (name == "") {
				continue;	
			}
			check = true;
			array_push(selected, name);
			// register this bot as seen
			var _bot =  global.Bots[$ selected[i]];
			_bot.seen = true;
		}
		if (!check) {
			continue;
		}
		ds_queue_enqueue(move_in_queue, move_in);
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

function clock_update() {
	var pct = oGame.get_battery_pct();
	morale = ceil(pct * morale_levels) - 1;
	morale = clamp(morale, 0, morale_levels - 1);
}

global.Interface.Clock.add_listener(object_index);

morale_dialogue = [
	[ // dire
		[["You REALLY shouldn't bother people like this.", 2, 1]],
		[["Happiness seems like a distant memory now.", 2, 0]],
		[["I long for the days before you were around.", 2, 0]],
		[["I want to leave this place,^ but I just don't know where I could go.", 2, 1]],
		[["I believe we should start turning people away.^ It's not nice but,^ honestly,^ what do we have to offer them?", 2, 0]],
		[["Have you been able to sleep lately?", 2, 1]],
	],
	[ // bad
		[["Are you a tourist?", 2, 0]],
		[["I am worried about our future...", 2, 0]],
		[["Some people have no consideration for others,^ do they?", 2, 0]],
		[["I had a nightmare last night.", 2 , 1]],
		[["I'm sorry,^ have we met before?", 2, 0]],
		[["My friend hangs around some bad people.", 2, 0], ["You didn't hear that from me though.", 2, 2]],
		[["I don't think Dorian will keep giving me free batteries for much longer.", 2, 0]],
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
		[["As time passes, our {ysolar panels} degrade and eventually need maintenance.", 2, 0]],
	],
	[ // good
		[["Can I have hair like yours?", 2, 0]],
		[["The head of treasurehunters guild has been away for quite a while.", 2, 0]],
		[["Do you really think its true that Earth is billions of years old?", 2, 0]],
		[["How dangerous is it out there?", 2, 0]],
		[["Happy stuff because we are doing good!", 2, 2]],
		[["Fishing is such a thrill,^ there's all sorts of garbage in the lagoon!", 2, 2]]
	]
];

time_dialogue = [];