instances = [];
//trash = [];

update_queue = ds_queue_create();

show_bots = true;

move_in_queue = ds_queue_create();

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
			//array_push(trash, instance._id);
		}
	}
	/*
	while (!ds_queue_empty(delete_queue)) {
		var inst = ds_queue_head(delete_queue);
		instance_destroy(inst);
	}
	*/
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

death_chance = .2;

function death() {
	// check if there are bots
	var len = array_length(global.data.Cluster.bots);
	if (len < 1) {
		return;	
	}
	// roll for death
	var r = random_range(0, 1);
	if (death_chance < r) {
		return;
	}
	// roll for bot
	r = round(random_range(0, len - 1));
	// if instance is active, deactivate it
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
	// save queued move ins
}

function load() {
	// register bots
	register_bots();
	// load saved move ins	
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