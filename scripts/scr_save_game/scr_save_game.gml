function scr_save_game(){
	show_debug_message("Save to " + SAVE_FILE);
	file_delete(SAVE_FILE);
	ini_open(SAVE_FILE);
	ini_write_real("Time", "f_timestamp", date_current_datetime());
	sections = struct_get_names(global.data);
	s_len = array_length(sections);
	for (i = 0; i < s_len; i ++) {
		keys = struct_get_names(global.data[$ sections[i]]);
		switch(sections[i]) {
			case "DayQueue":
				q_len = ds_priority_size(global.data.DayQueue);
				ini_write_real(sections[i], "event_no", q_len);
				dummy = ds_priority_create();
				ds_priority_copy(dummy, global.data.DayQueue);
				j = 0;
				while (j < q_len) {
					event = ds_priority_find_min(dummy);
					time = ds_priority_find_priority(dummy, event);
					ds_priority_delete_value(dummy, event);
					section = "Event_" + string(j ++);
					scr_len = array_length(event);
					ini_write_real(section, "scr_no", scr_len);
					for (k = 0; k < scr_len; k ++) {
						section += "_Script_" + string(k);
						ini_write_string(section, "id", string(event[k].id));
						par_len = array_length(event[k].params);
						for (l = 0; l < par_len; l ++) {
							ini_write_string(section, "param_" + string(l), string(event[k].params[l]));
						}
					}
				}
				break;
			case "Cluster":
				// bots
				ini_write_real(sections[i], "condition", global.data.Cluster.condition);
				b_len = array_length(global.data.Cluster.bots);
				ini_write_real(sections[i], "bot_no", b_len);
				for (j = 0; j < b_len; j ++) {
					b = global.data.Cluster.bots[j];
					section = "Bot_" + string(j);
					ini_write_real(section, "type", b.type);
					ini_write_real(section, "active", b.active);
				}
				// battery
				ini_write_real(sections[i], "batt_type", global.data.Cluster.battery.type);
				ini_write_real(sections[i], "batt_chrg", global.data.Cluster.battery.charge);
				// panels
				p_len = array_length(global.data.Cluster.panels);
				ini_write_real(sections[i], "panel_no", p_len);
				for (j = 0; j < p_len; j ++) {
					p = global.data.Cluster.panels[j];
					section = "Panel_" + string(j);
					ini_write_real(section, "x", p._x);
					ini_write_real(section, "y", p._y);
					ini_write_real(section, "type", p.type);
					ini_write_real(section, "eff", p.efficiency);
				}
				break;
			default:
				k_len = array_length(keys);
				for (j = 0; j < k_len; j ++) {
					value = global.data[$ sections[i]][$ keys[j]];
					ini_write_real(sections[i], keys[j], value);
				}
				break;
		}
	}
	ini_close();
}