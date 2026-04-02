function get_ts_minutes(_ts) {
	return date_get_hour(_ts) * 60 + date_get_minute(_ts);
}

// display values
d_hour = "0";
d_min = "00";
d_days = [
	"Sun",
	"Mon",
	"Tues",
	"Wed",
	"Thurs",
	"Fri",
	"Sat"
];

// time values
minute_steps = 60;//60 * 60; // minute length in steps
day_mins = 24 * 60; // day length in minutes
week_days = array_length(d_days);

function update_time_display() {
	temp = global.data.Time.minutes % 60;
	d_min = (temp < 10) ? "0" + string(temp) : string(temp);
	d_hour = string((global.data.Time.minutes - d_min) / 60);
}

bot_drain_rate = 1;
net_minute_charge = 0; // for display purpose

listeners = [];
listen_len = 0;

function process_energy(minutes) {
	minutes = clamp(minutes, 0, 24 * 60);
	if (minutes == 0) {
		return;	
	}
	// panels
	var panel_charge = 0;
	for (var j = 0; j < global.data.Cluster.next_panel_index; j ++) {
		var panel = global.data.Cluster.panels[j];
		if (panel.efficiency <= 0 || !panel.active) {
			continue;	
		}
		var charge_rate = global.panel_types[panel.type].wear_rate;
		var wear_rate =  global.panel_types[panel.type].charge_rate;
		var i_eff = panel.efficiency;
		var time = minutes;
		// bound time in case that panel reaches 0 within minutes
		var bound = i_eff / wear_rate;
		if (bound < time) {
			time = bound;
		}
		var f_eff = panel.efficiency - (wear_rate * time);
		var area = time * (f_eff + ((i_eff - f_eff) / 2));
		panel_charge += area * charge_rate;
		global.data.Cluster.panels[j].efficiency = f_eff;
		if (instance_exists(panel._id)) {
			panel._id.refresh();	
		}
	}
	// bots
	var bot_len = array_length(global.data.Cluster.bots);
	var bot_drain = bot_len * bot_drain_rate * minutes;
	// battery
	var diff = panel_charge - bot_drain;
	var new_charge = global.data.Cluster.battery.charge + diff;
	new_charge = clamp(new_charge, 0, global.data.Cluster.battery.max_charge);
	global.data.Cluster.battery.charge = new_charge;
	net_minute_charge = diff;
}

/*
death_chance = 0.25;

function process_bot_death() {
	var death_threshold = global.data.Cluster.battery.max_charge * .10;
	if (global.data.Cluster.battery.charge > death_threshold) {
		return;	
	}
	var bot_len = array_length(global.data.Cluster.bots);
	var rng = random_range(0, 1);
	if (rng < death_chance) {
		rng = round(random_range(0, bot_len - 1));
		var bot = global.data.Cluster.bots[rng];
		array_delete(global.data.Cluster.bots, rng, 1);
		array_push(global.data.Cluster.grave, bot);
	}
}
*/

function process_events() {
	while (ds_priority_find_priority(global.data.DayQueue, ds_priority_find_min(global.data.DayQueue)) < global.data.Time.minutes) {
		var _script = ds_priority_delete_min(global.data.DayQueue);
		script_execute_ext(_script._id, _script.params);
	}
}

ts = 0;

function start_time_session() {
	// current time values
	ts = date_current_datetime();
	global.data.Time.i_timestamp = ts;
	global.week_day = date_get_weekday(global.data.Time.i_timestamp);
	global.data.Time.minutes = 720;//get_ts_minutes(global.data.Time.i_timestamp);
	update_time_display();
	
	// load save file
	var save_val = scr_load_save(ts);
	if (save_val != noone) {
		// process time shift
		for (i = 0; i < save_val[0]; i ++) {
			if (i == 0) {
				minute_diff = day_mins - save_val[1];
				process_energy(minute_diff);
				continue;
			}
			init_day(true);
			process_energy(day_mins);
		}

		if (save_val[0] < 1) {
			init_day(true); // use save day queue
			var mins = global.data.Time.minutes - save_val[1];
			process_energy(mins);
		} else {
			init_day(false);
			process_energy(global.data.Time.minutes);
		}
	} else {
		// load defaults
		scr_populate_Milestones();
		init_day(false);
	}
	
	global.day_progress = global.data.Time.minutes / day_mins;
	
	// process events
	process_events();
	
	// allow passage of time
	var stepsecond_offset = 0;//date_get_second(ts) * 60; // seconds into current minute in steps
	alarm[0] = minute_steps - stepsecond_offset;
}

function init_day(is_simulated) {
	
	// roll random for storm
	
	// execute milestone scripts
	process_milestones();
	// process bots
	//process_bot_death();
	global.Interface.Bots.death();
	// end if simulated
	if (is_simulated) {
		return;	
	}
	// populate day queue
	scr_populate_DayQueue();
}

function process_milestones() {
	while (global.data.Time.days_passed >= ds_priority_find_priority(global.data.Milestones, ds_priority_find_min(global.data.Milestones))) {
		var scr = ds_priority_delete_min(global.data.Milestones);
		script_execute_ext(scr._id, scr.params);
	}
}

function update_listeners() {
	for (var i = 0; i < listen_len; i ++) {
		with (listeners[i])	{
			clock_update();	
		}
	}	
}

function add_listener(obj_index) {
	array_push(listeners, obj_index);
	listen_len ++;
}

//add_listener(oSolarPanel);
add_listener(oBattery);