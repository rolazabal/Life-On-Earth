function scr_save_game() {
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
					var section = "Item_" + string(j);
					
					ini_write_string(section, "name", global.data.Inventory[j].item.name);
					ini_write_real(section, "quant", global.data.Inventory[j].quant);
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
					ini_write_real(section, "day", day);
					ini_write_string(section, "scr", script_get_name(mile._id));
					var p_len = array_length(mile.params);
					ini_write_real(section, "param_no", p_len);
					for (var k = 0; k < p_len; k ++) {
						ini_write_string(section, "param_" + string(k), string(mile.params[k]));
					}
				}
				ds_priority_destroy(dummy);
				break;
			case "DayQueue":
				var q_len = ds_list_size(global.data.DayQueue);
				ini_write_real(sections[i], "event_no", q_len);
				
				for (var j = 0; j < q_len; j ++) {
					var event = ds_list_find_value(global.data.DayQueue, j);
					
					var section = "Event_" + string(j);
					ini_write_real(section, "time", event.time);
					ini_write_string(section, "scr", script_get_name(event._id));
					
					var p_len = array_length(event.params);
					ini_write_real(section, "param_no", p_len);
					
					for (var k = 0; k < p_len; k++) {
						ini_write_string(section, "param_" + string(k), string(event.params[k]));	
					}
				}
				break;
			case "Cluster":
				// bots
				var b_len = array_length(global.data.Cluster.bots);
				ini_write_real(sections[i], "bot_no", b_len);
				for (var j = 0; j < b_len; j ++) {
					var entry = global.data.Cluster.bots[j];
					var section = "Bot_" + string(j);
					ini_write_string(section, "name", entry.bot.name);
					//ini_write_real(section, "type", bot.type);
					ini_write_real(section, "active", entry.active);
				}
				// battery
				//ini_write_real(sections[i], "batt_type", global.data.Cluster.battery.type);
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
				// grave
				var g_len = array_length(global.data.Cluster.grave);
				ini_write_real(sections[i], "grave_no", g_len);
				for (var j = 0; j < g_len; j ++) {
					var g = global.data.Cluster.grave[j];
					var section = "Grave_" + string(j);
					ini_write_string(section, "name", g.bot.name);
					ini_write_real(section, "type", g.type);
					ini_write_real(section, "day", g.day);
				}
				// lost item
				ini_write_real(sections[i], "lost_item", global.data.Cluster.lost_item != noone);
				ini_write_string(sections[i], "item_owner", global.data.Cluster.lost_item);
				break;
			case "Progress":
				var keys = struct_get_names(global.data[$ sections[i]]);
				var k_len = array_length(keys);
				for (var j = 0; j < k_len; j ++) {
					if (keys[j] == "locked_treasures") {
						var l_len = array_length(global.data.Progress.locked_treasures);
						ini_write_real(sections[i], "locked_tres_no", l_len);
						for (var k = 0; k < l_len; k ++) {
							ini_write_real(sections[i], "locked_tres_" + string(k), global.data.Progress.locked_treasures[k]);
						}
						continue;
					}
					var value = global.data[$ sections[i]][$ keys[j]];
					ini_write_real(sections[i], keys[j], value);
				}
				break;
			case "Settings":
			case "Shop":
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
	// desert
	global.Interface.Desert.save();
	// move ins
	global.Interface.Bots.save();
}