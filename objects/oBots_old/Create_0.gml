instances = [];

show_bots = true;

activity_queue = ds_queue_create();

death_chance = .5;

function set_state(_entry, isActive) {
	_entry.active = isActive;
	ds_queue_enqueue(activity_queue, {entry: _entry, active: isActive});
}

function add(bot) {
	
}

function death() {
	var len = array_length(global.data.Cluster.bots);
	if (len < 1) {
		return;	
	}
	var r = random_range(0, 1);
	if (r <= death_chance) {
		r = round(random_range(0, len - 1));
		var entry = global.data.Cluster.bots[r];
		len = array_length(instances);
		var index = -1;
		for (var i = 0; i < len; i ++) {
			var inst = instances[i];
			if (inst.name == entry.bot.name) {
				index = i;
				break;
			}
		}
		if (index != -1) {
			var inst = instances[index]._inst;
			if (instance_exists(inst)) {
				instances[index]._inst.disappear();
			} else {
				instance_activate_object(inst);
				instance_destroy(inst);
				array_delete(instances, index, 1);
			}
		}
		array_push(global.data.Cluster.grave, {bot: entry.bot, type: 0});
		array_delete(global.data.Cluster.bots, r, 1);
	}
}

function create_instance(entry) {
	var new_inst = {
		name: entry.bot.name,
		_inst: instance_create_layer(0, 0, "Instances", oBot)
	};
	new_inst._inst.appear(entry.bot);
	new_inst._inst.index = array_length(instances);
	array_push(instances, new_inst);
}

function remove_instance(name) {
	len = array_length(instances);
	var index = -1;
	for (var i = 0; i < len; i ++) {
		var inst = instances[i];
		if (inst.name == name) {
			index = i;
			break;
		}
	}
	if (index == -1) {
		return;	
	}
	array_delete(instances, index, 1);
}

function initialize_instances() {
	if (!show_bots) {
		return;	
	}
	var len = array_length(global.data.Cluster.bots);
	instances = [];
	for (var i = 0; i < len; i ++) {
		var entry = global.data.Cluster.bots[i];
		if (!entry.active) {
			continue;	
		}
		create_instance(entry);
	}
}

function update_instance(update_obj) {
	var len = array_length(instances);
	var index = -1;
	for (var i = 0; i < len; i ++) {
		var inst = instances[i];
		if (inst.name == update_obj.entry.bot.name) {
			index = i;
			break;
		}
	}
	if (update_obj.active) {
		if (index != -1) {
			instance_activate_object(instances[index]._inst);
			instances[index]._inst.appear(update_obj.entry.bot);
			return;
		}
		// add instance
		create_instance(update_obj.entry);
	} else {
		if (index == -1) {
			return;
		}
		// delete instance
		instances[index]._inst.disappear();
		//array_delete(instances, index, 1);
	}
}

function hide() {
	show_bots = false;
	while(array_length(instances) != 0) {
		var inst = array_pop(instances);
		instance_destroy(inst._inst);
	}
}

function show() {
	show_bots = true;
	initialize_instances();
}