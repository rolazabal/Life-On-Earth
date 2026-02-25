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
minute_steps = 60 * 60; // minute length in steps
day_mins = 24 * 60; // day length in minutes
week_days = array_length(d_days);

function update_time_display() {
	temp = global.data.Time.minutes % 60;
	d_min = (temp < 10) ? "0" + string(temp) : string(temp);
	d_hour = string((global.data.Time.minutes - d_min) / 60);
}

bot_drain_rate = 1;
net_minute_charge = 0; // for display purpose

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
day_initial_charge = global.data.Cluster.battery.charge;

function process_condition() {
	// change condition proportional to battery percentage
	diff = day_initial_charge - global.data.Cluster.battery.charge;
	weight = 0.2;
	pct = (global.data.Cluster.battery.charge / global.data.Cluster.battery.max_charge) * weight;
	if (diff > 0) {
		global.data.Cluster.condition -= 1 - pct;
	} else {
		global.data.Cluster.condition += pct;
	}
	// reset initial charge
	day_initial_charge = global.data.Cluster.battery.charge;
}
*/

TimeBuckets = {
	early: [300, 1020],
	normal: [720, 1380],
	late: [1320, 300]
};
death_chance = 0.25;
charge_death_threshold = 20; // maybe calculate this value as like 10% of battery capacity ?

function process_bots() {
	var bot_len = array_length(global.data.Cluster.bots);
	if (global.data.Cluster.battery.charge <= charge_death_threshold) {
		var rng = random_range(0, 1);
		if (rng < death_chance) {
			rng = round(random_range(-0.4, bot_len - 0.6));
			var bot = global.data.Cluster.bots[rng];
			array_delete(global.data.Cluster.bots, rng, 1);
			array_push(global.data.Cluster.grave, bot);
			bot_len --;
		}
	}
	for (var i = 0; i < bot_len; i ++) {
		if (global.data.Cluster.bots[i].active == true) {
			ds_priority_add(global.data.DayQueue, [
				{
					id: scr_bot_activity,
					params: [i, false]
				}
			], TimeBuckets.late[1]);
			continue;
		}
		var b = round(random_range(0, 2));
		if (b == 0) {
			ds_priority_add(global.data.DayQueue, [
				{
					id: scr_bot_activity,
					params: [i, true]
				}
			], TimeBuckets.early[0]);
			ds_priority_add(global.data.DayQueue, [
				{
					id: scr_bot_activity,
					params: [i, false]
				}
			], TimeBuckets.early[1]);
		} else if (b == 1) {
			ds_priority_add(global.data.DayQueue, [
				{
					id: scr_bot_activity,
					params: [i, true]
				}
			], TimeBuckets.normal[0]);
			ds_priority_add(global.data.DayQueue, [
				{
					id: scr_bot_activity,
					params: [i, false]
				}
			], TimeBuckets.normal[1]);	
		} else {
			ds_priority_add(global.data.DayQueue, [
				{
					id: scr_bot_activity,
					params: [i, true]
				}
			], TimeBuckets.late[0]);
		}
	}
}

function process_events() {
	while (ds_priority_find_priority(global.data.DayQueue, ds_priority_find_min(global.data.DayQueue)) < global.data.Time.minutes) {
		var scripts = ds_priority_delete_min(global.data.DayQueue);
		var len = array_length(scripts);
		for (var i = 0; i < len; i ++) {
			if (variable_struct_exists(scripts[i], "params")) {
				script_execute_ext(scripts[i].id, scripts[i].params);
			} else {
				script_execute(scripts[i].id);
			}
		}
	}
}

ts = 0;

function start_time_session() {
	// current time values
	ts = date_current_datetime();
	global.data.Time.i_timestamp = ts;
	global.week_day = date_get_weekday(global.data.Time.i_timestamp);
	global.data.Time.minutes = get_ts_minutes(global.data.Time.i_timestamp);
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
		init_day(false);
		if (save_val[0] < 1) {
			var mins = global.data.Time.minutes - save_val[1];
			process_energy(mins);
		} else {
			process_energy(global.data.Time.minutes);
		}
	} else {
		init_day(false);	
	}
	
	// process events
	process_events();
	
	// allow passage of time
	stepsecond_offset = date_get_second(ts) * 60; // seconds into current minute in steps
	alarm[0] = minute_steps - stepsecond_offset;
}

function init_day(is_simulated) {
	// roll random for storm
	
	// execute milestone scripts
	process_milestones();
	// end if simulated
	if (is_simulated) {
		return;	
	}
	// process bots
	process_bots();
	// populate day queue
	scr_populate_DayQueue();
}

function process_milestones() {
	while (global.data.Time.days_passed >= ds_priority_find_priority(global.data.Milestones, ds_priority_find_min(global.data.Milestones))) {
		var scr = ds_priority_delete_min(global.data.Milestones);
		script_execute_ext(scr._id, scr.params);
	}
}