function scr_load_save(ts){
	var time_penalty = 7;
	show_debug_message("Load from " + SAVE_FILE);
	// check save file
	if (!file_exists(SAVE_FILE)) {
		return noone;
	}

	ini_open(SAVE_FILE);
		
	// player
	var section = "Player";
	var file_max_hp = ini_read_real(section, "max_hp", -1);
	if (file_max_hp == -1) {
		return noone;
	}
	global.data.Player.max_hp = file_max_hp;
	var file_hp = ini_read_real(section, "hp", -1);
	if (file_hp == -1) {
		//return noone;	
	}
	global.data.Player.hp = clamp(file_hp, 1, global.player_max_health);
	
	// inventory
	global.data.Inventory = [];
	section = "Inventory"
	var i_len = ini_read_real(section, "item_no", -1);
	if (i_len == -1) {
		//return noone;	
	}
	for (var i = 0; i < i_len; i ++) {
		section = "Item_" + string(i);
		var file_item = ini_read_string(section, "name", "");
		if (file_item == "") {
			//return noone;	
		}
		var item_ref = scr_find_item(file_item);
		var file_item_quant = ini_read_real(section, "quant", 1);
		//array_push(global.data.Inventory, global.Items[$ item_ref]);
		global.Interface.Game.inventory_add_item(global.Items[$ item_ref], file_item_quant);
	}
		
	// milestones
	section = "Milestones";
	var m_len = ini_read_real(section, "mile_no", -1);
	for (var i = 0; i < m_len; i++) {
		section = "Mile_" + string(i);
		var m_day = ini_read_real(section, "day", -1);
		var m_scr = ini_read_string(section, "scr", "");
		var p_len = ini_read_real(section, "param_no", -1);
		var m_params = [];
		for (var j = 0; j < p_len; j ++) {
			var p = ini_read_string(section, "param_" + string(j), -1);
			array_push(m_params, p);
		}
		var _script = {
			_id: asset_get_index(m_scr),
			params: m_params
		};
		ds_priority_add(global.data.Milestones, _script, m_day);
	}
	
	// resources
	section = "Resources";
	var file_rock = ini_read_real(section, "rock", 0);
	var file_metal = ini_read_real(section, "metal", 0);
	var file_plastic = ini_read_real(section, "plastic", 0);
	global.data.Resources.rock = file_rock;
	global.data.Resources.metal = file_metal;
	global.data.Resources.plastic = file_plastic;
		
	// bots
	global.data.Cluster.bots = [];
	var b_len = ini_read_real("Cluster", "bot_no", -1);
	for (var i = 0; i < b_len; i ++) {
		section = "Bot_" + string(i);
		var file_name = ini_read_string(section, "name", "");
		var file_active = ini_read_real(section, "active", 0);
		var bot = {
			bot: scr_find_bot(file_name),
			active: file_active
		};
		array_push(global.data.Cluster.bots, bot);
	}
		
	// battery
	section = "Cluster";
	//var file_type = ini_read_real(section, "batt_type", -1);
	var file_charge = ini_read_real(section, "batt_chrg", -1);
	//global.data.Cluster.battery.type = file_type;
	global.data.Cluster.battery.charge = file_charge;
		
	// panels
	global.data.Cluster.panels = [];
	section = "Cluster";
	var p_len = ini_read_real(section, "panel_no", -1);
	global.data.Cluster.next_panel_index = p_len;
	for (var i = 0; i < p_len; i ++) {
		section = "Panel_" + string(i);
		var p_x = ini_read_real(section, "x", -1);
		var p_y = ini_read_real(section, "y", -1);
		var p_type = ini_read_real(section, "type", -1);
		var p_active = ini_read_real(section, "active", -1);
		var p_eff = ini_read_real(section, "eff", -1);
		var panel = {
			type: p_type,
			active: bool(p_active),
			efficiency: p_eff,
			_x: p_x,
			_y: p_y,
			_id: noone
		};
		array_push(global.data.Cluster.panels, panel);
	}
		
	// grave
	global.data.Cluster.grave = [];
	var g_len = ini_read_real("Cluster", "grave_no", -1);
	for (var i = 0; i < g_len; i ++) {
		section = "Grave_" + string(i);
		var file_name = ini_read_string(section, "name", "");
		var file_type = ini_read_real(section, "type", 0);
		var file_day = ini_read_real(section, "day", 0);
		var grave = {
			bot: scr_find_bot(file_name),
			type: file_type,
			day: file_day
		};
		array_push(global.data.Cluster.grave, grave);
	}
	
	// shop
	section = "Shop";
	var file_acc = ini_read_real(section, "accumulation", 0);
	var file_open = ini_read_real(section, "open", -1);
	var file_house_open = ini_read_real(section, "house_open", -1);
	global.data.Shop.accumulation = file_acc;
	//global.data.Shop.open = file_open;
	//global.data.Shop.house_open = file_house_open;
		
	// load time values
	section = "Time"
	//global.data.Time.days_passed = ini_read_real(section, "days_passed", -1);
	var initial_ts = ini_read_real(section, "initial_ts", 0);
	global.data.Time.initial_ts = initial_ts;
	
	// check if user saved properly
	var past_ts = -1;
	var file_i_ts = ini_read_real(section, "load_ts", -1);
	var file_f_ts = ini_read_real(section, "save_ts", -1);
	if (file_i_ts >= file_f_ts) {
		// user did not save, use initial as reference
		show_debug_message("no save");
		past_ts = file_i_ts;
	} else {
		// normal, use final as reference
		show_debug_message("normal");
		past_ts = file_f_ts;
	}
	// check for time travel penalty
	var date_diff = time_penalty;
	if (past_ts > ts) {
		// time travel penalty
		show_debug_message("time penalty enacted");
	} else {
		show_debug_message("no time penalty");
		var past_date = date_date_of(file_f_ts); // this needs to use ts from save generation
		var this_date = date_date_of(ts);
		date_diff = date_day_span(past_date, this_date);
	}
		
	// day queue
	/*
	if (date_diff == 0) {
		section = "DayQueue";
		var event_no = ini_read_real(section, "event_no", 0);
		for (var i = 0; i < event_no; i ++) {
			section = "Event_" + string(i);
			var time = ini_read_real(section, "time", 0);
			var scr_name = ini_read_string(section, "scr", "");
			if (scr_name == "") {
				continue;
			}
			var param_len = ini_read_real(section, "param_no", 0);
			var params = [];
			for (var j = 0; j < param_len; j ++) {
				var param = ini_read_string(section, "param_" + string(j), "");
				if (param == "") {
					continue;	
				}
				// add parameter
				array_push(params, param);
			}
			// create value
			var _script = {
				_id: asset_get_index(scr_name),
				params: params
			};
			ds_priority_add(global.data.DayQueue, _script, time);
		}
	}
	*/
	if (date_diff == 0) {
		section = "DayQueue";
		
		var event_no = ini_read_real(section, "event_no", 0);
		for (var i = 0; i < event_no; i ++) {
			section = "Event_" + string(i);
			
			var time = ini_read_real(section, "time", 0);
			var scr_name = ini_read_string(section, "scr", "");
			if (scr_name == "") {
				continue;	
			}
			
			var param_no = ini_read_real(section, "param_no", 0);
			var params = [];
			for (var j = 0; j < param_no; j++) {
				var param = ini_read_string(section, "param_" + string(j), "");
				if (param == "") {
					continue;	
				}
				
				array_push(params, param);
			}
			
			var event = {
				time: time,
				_id: asset_get_index(scr_name),
				params: params
			};
			
			global.Interface.Game.add_event(event);
			//ds_list_add(global.data.DayQueue, event); this should be custom script function
		}
	}
	
	// progress
	section = "Progress";
	
	global.data.Progress.locked_treasures = [];
	var locked_no = ini_read_real(section, "locked_tres_no", 0);
	for (var i = 0; i < locked_no; i ++) {
		var tres = ini_read_real(section, "locked_tres_" + string(i), -1);
		if (tres == -1) {
			continue;	
		}
		array_push(global.data.Progress.locked_treasures, tres);
	}
	
	var names = struct_get_names(global.data.Progress);
	var len = array_length(names);
	for (var i = 0; i < len; i ++) {
		if (names[i] == "locked_treasures") {
			continue;	
		}
		var value = ini_read_real(section, names[i], 0);
		global.data.Progress[$ names[i]] = value;
	}
	
	// write load timestamp
	ini_write_real("Time", "load_ts", ts);
	
	// calculate days passed
	var days_passed = date_day_span(date_date_of(initial_ts), date_date_of(file_f_ts)); // from initial to creation of save
	global.data.Time.days_passed = days_passed;
	
	
	var file_minutes = ini_read_real("Time", "minutes", -1);
	var test_minutes = date_get_hour(file_f_ts) * 60 + date_get_minute(file_f_ts);
	
	show_debug_message(string(file_minutes) + " == " + string(test_minutes));
	
	ini_close();
		
	// desert
	global.Interface.Desert.load();
		
	// move ins
	global.Interface.Bots.load();
	
	// lost item
	// something
		
	// return time info tuple
	return [date_diff, file_minutes];
}