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

session_started = false;

function update_time_display() {
	temp = global.clock_vars.minutes % 60;
	d_min = (temp < 10) ? "0" + string(temp) : string(temp);
	d_hour = string((global.clock_vars.minutes - d_min) / 60);
}

bot_drain_rate = 3;
net_minute_charge = 0; // for display purpose

listeners = [];
listen_len = 0;

function process_energy(minutes) {
	minutes = clamp(minutes, 0, day_mins);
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
		var charge_rate = global.panel_types[panel.type].charge_rate;
		var wear_rate =  global.panel_types[panel.type].wear_rate;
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
	// used for morale
	net_minute_charge = diff / minutes;
}

day_queue_index = 0;

function process_events() {
	var event = ds_list_find_value(global.data.DayQueue, day_queue_index);
	
	while(event != undefined && event != 0 && event.time < global.clock_vars.minutes) {
		script_execute_ext(event._id, event.params);
		
		day_queue_index ++;
		
		event = ds_list_find_value(global.data.DayQueue, day_queue_index);
	}
}

function start_time_session(save_val) {
	session_started = true;
	
	// current time values
	var ts = global.data.Time.session_ts;
	global.week_day = date_get_weekday(ts);
	global.clock_vars.minutes = get_ts_minutes(ts);
	update_time_display();
	
	// check save values
	if (save_val != noone) {
		// process time shift
		for (i = 0; i < save_val[0]; i ++) {
			if (i == 0) {
				minute_diff = day_mins - save_val[1];
				process_energy(minute_diff);
				continue;
			}
			global.data.Time.days_passed ++;
			global.Interface.Bots.death();
			init_day(true);
			process_energy(day_mins);
		}

		if (save_val[0] < 1) {
			// game was saved today
			init_day(true);
			var mins = global.clock_vars.minutes - save_val[1];
			process_energy(mins);
		} else {
			// game was not saved today
			global.data.Time.days_passed ++;
			global.Interface.Bots.death();
			init_day(false);
			process_energy(global.clock_vars.minutes);
		}
	} else {
		// no save, load defaults
		scr_populate_Milestones();
		init_day(false);
	}
	
	process_events();
	
	update_listeners(false);
	
	// allow passage of time
	var stepsecond_offset = date_get_second(ts) * 60; // seconds into current minute in steps
	alarm[0] = minute_steps - stepsecond_offset;
}

function init_day(is_simulated) {
	day_queue_index = 0;
	
	// execute milestone scripts
	process_milestones();
	
	//update bot stuff
	global.Interface.Bots.update_morale();
	global.Interface.Bots.update_reserve();

	// end if simulated
	if (is_simulated) {
		return;	
	}
	
	// bad ending checks
	if (global.data.Progress.bad_end) {
		return;	
	}
	
	var b_len = array_length(global.data.Cluster.bots);
	
	if (b_len == 0) {
		global.Interface.Game.bad_ending();
		
		return;
	}
	
	// populate day queue
	scr_populate_DayQueue();
	
	// easter egg
	var ts = date_current_datetime();
	global.clock_vars.easter = ((date_get_month(ts) == 10 && date_get_day(ts) == 3) || (date_get_month(ts) == 8 && date_get_day(ts) == 26));
}

function process_milestones() {
	while (global.data.Time.days_passed >= ds_priority_find_priority(global.data.Milestones, ds_priority_find_min(global.data.Milestones))) {
		var scr = ds_priority_delete_min(global.data.Milestones);
		script_execute_ext(scr._id, scr.params);
	}
}

function update_listeners(isNewDay) {
	for (var i = 0; i < listen_len; i ++) {
		with (listeners[i])	{
			clock_update(isNewDay);	
		}
	}	
}

function add_listener(obj_index) {
	array_push(listeners, obj_index);
	listen_len ++;
}

function sync_clock() {
	if (!session_started) {
		return;	
	}
	
	show_debug_message("SYNC");
	
	var current_ts = date_current_datetime();
	
	var days_passed = date_day_span(date_date_of(global.data.Time.session_ts), date_date_of(current_ts));
	
	var diff = days_passed - global.data.Time.days_passed;
	
	for (i = 0; i < diff; i ++) {
		if (i == 0) {
			var minute_diff = day_mins - global.clock_vars.minutes;
			process_energy(minute_diff);
				
			// set time and process events
			global.clock_vars.minutes = day_mins;
				
			process_events();
			continue;
		}
		global.data.Time.days_passed ++;
		global.Interface.Bots.death();
		init_day(true);
		process_energy(day_mins);
	}
		
	if (diff != 0) {
		init_day(false);
		
		update_listeners(true);
	} else {
		update_listeners(false);	
	}
		
	// set time and process energy and events
	global.week_day = date_get_weekday(current_ts);
	global.clock_vars.minutes = get_ts_minutes(current_ts);
		
	process_events();

	// update time display
	update_time_display();
		
	var stepsecond_offset = date_get_second(current_ts) * 60; // seconds into current minute in steps
	alarm[0] = minute_steps - stepsecond_offset;
}

add_listener(oSolarPanel);
add_listener(oDorian); // kick player out of shop

function init_minute() {
	var new_day = (++ global.clock_vars.minutes > day_mins);

	if (new_day) {
		// process new day stuff
		global.data.Time.days_passed ++;
		global.week_day = ++global.week_day % week_days;
		global.clock_vars.minutes = 0;
	
		global.Interface.Bots.death();
	
		init_day(false);
	}

	process_energy(1);

	process_events();

	update_time_display();

	update_listeners(new_day);

	if (room == rDesert && global.clock_vars.minutes % 60 == 0) {
		oGame.play_hourly_bgm();	
	}

	alarm[0] = minute_steps;	
}