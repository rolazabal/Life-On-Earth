function scr_save_game(){
	show_debug_message("Save to " + SAVE_FILE);
	file_delete(SAVE_FILE);
	ini_open(SAVE_FILE);
	ini_write_real("Time", "f_timestamp", date_current_datetime());
	var sections = struct_get_names(global.data);
	var s_len = array_length(sections);
	for (var i = 0; i < s_len; i ++) {
		switch(sections[i]) {
			case "Inventory":
				var i_len = array_length(global.data.Inventory);
				ini_write_real(sections[i], "item_no", i_len);
				for (var j = 0; j < i_len; j ++) {
					ini_write_string(sections[i], "item_" + string(j), global.data.Inventory[j].name);
				}
				break;
			case "Milestones":
				var m_len = ds_priority_size(global.data.Milestones);
				ini_write_real(sections[i], "mile_no", m_len);
				var dummy = ds_priority_create();
				ds_priority_copy(dummy, global.data.Milestones);
				var j = 0;
				while (j < m_len) {
					var mile = ds_priority_find_min(dummy);
					var day = ds_priority_find_priority(dummy, mile);
					ds_priority_delete_value(dummy, mile);
					var section = "Mile_" + string(j ++);
					ini_write_real(section, "id", mile._id);
					var p_len = array_length(mile.params);
					ini_write_real(section, "param_no", p_len);
					for (var k = 0; k < p_len; k ++) {
						ini_write_string(section, "param_" + string(k), string(mile.params[k]));
					}
				}
				ds_priority_destroy(dummy);
				/*
				var m_len = array_length(global.data.Milestones);
				for (var j = 0; j < m_len; j++) {
					var section = "Mile_" + string(j);
					var mile = global.data.Milestones[j];
					ini_write_real(section, "day", mile.day);
					ini_write_real(section, "scr_id", mile.id);
					var p_len = array_length(mile.params);
					ini_write_real(section, "param_no", p_len);
					for (var k = 0; k < p_len; k ++) {
						var key = "param_" + string(k);
						ini_write_real(section, key, mile.params[k]);
					}
				}
				*/
				break;
			case "DayQueue":
				var q_len = ds_priority_size(global.data.DayQueue);
				ini_write_real(sections[i], "event_no", q_len);
				var dummy = ds_priority_create();
				ds_priority_copy(dummy, global.data.DayQueue);
				var j = 0;
				while (j < q_len) {
					var event = ds_priority_find_min(dummy);
					var time = ds_priority_find_priority(dummy, event);
					ds_priority_delete_value(dummy, event);
					var section = "Event_" + string(j ++);
					var scr_len = array_length(event);
					ini_write_real(section, "scr_no", scr_len);
					for (var k = 0; k < scr_len; k ++) {
						section += "_Script_" + string(k);
						ini_write_string(section, "id", string(event[k].id));
						var par_len = array_length(event[k].params);
						ini_write_real(section, "param_no", string(par_len));
						for (var l = 0; l < par_len; l ++) {
							ini_write_string(section, "param_" + string(l), string(event[k].params[l]));
						}
					}
				}
				ds_priority_destroy(dummy);
				break;
			case "Cluster":
				// bots
				ini_write_real(sections[i], "condition", global.data.Cluster.condition);
				var b_len = array_length(global.data.Cluster.bots);
				ini_write_real(sections[i], "bot_no", b_len);
				for (var j = 0; j < b_len; j ++) {
					var bot = global.data.Cluster.bots[j];
					var section = "Bot_" + string(j);
					ini_write_string(section, "name", bot.type.name);
					//ini_write_real(section, "type", bot.type);
					//ini_write_real(section, "active", bot.active);
				}
				// battery
				ini_write_real(sections[i], "batt_type", global.data.Cluster.battery.type);
				ini_write_real(sections[i], "batt_chrg", global.data.Cluster.battery.charge);
				// panels
				var p_len = array_length(global.data.Cluster.panels);
				ini_write_real(sections[i], "panel_no", p_len);
				for (var j = 0; j < p_len; j ++) {
					var p = global.data.Cluster.panels[j];
					var section = "Panel_" + string(j);
					ini_write_real(section, "x", p._x);
					ini_write_real(section, "y", p._y);
					ini_write_real(section, "type", p.type);
					ini_write_real(section, "active", p.active);
					ini_write_real(section, "eff", p.efficiency);
				}
				break;
			default:
				var keys = struct_get_names(global.data[$ sections[i]]);
				var k_len = array_length(keys);
				for (var j = 0; j < k_len; j ++) {
					var value = global.data[$ sections[i]][$ keys[j]];
					ini_write_real(sections[i], keys[j], value);
				}
				break;
		}
	}
	ini_close();
	oDesert.save();
}