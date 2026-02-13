function scr_load_save(ts){
	var time_penalty = 7;
	show_debug_message("Load from " + SAVE_FILE);
	// check save file
	if (file_exists(SAVE_FILE)) {
		ini_open(SAVE_FILE);
		// load time values
		global.data.Time.days_passed = ini_read_real("Time", "days_passed", -1);
		// check if user saved properly
		var past_ts = -1;
		var file_i_ts = ini_read_real("Time", "i_timestamp", -1);
		var file_f_ts = ini_read_real("Time", "f_timestamp", -1);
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
		if (past_ts >= ts) {
			// time travel penalty
			show_debug_message("time penalty enacted");
		} else {
			show_debug_message("no time penalty");
			var past_date = date_date_of(past_ts);
			var this_date = date_date_of(ts);
			date_diff = date_day_span(past_date, this_date);
		}
		global.data.Time.days_passed += date_diff;
		// overwrite initial and final timestamps and days passed
		ini_write_real("Time", "i_timestamp", ts);
		// ini_write_real("Time", "f_timestamp", ts);
		// ini_write_real("Time", "days_passed", global.data.Time.days_passed);
		var file_minutes = ini_read_real("Time", "minutes", -1);
		ini_close();
		// return time info tuple
		return [date_diff, file_minutes];
	}
	return noone;
}