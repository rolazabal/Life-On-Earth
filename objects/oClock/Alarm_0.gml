process_energy(1);

if (++ global.data.Time.minutes > day_mins) {
	// process new day stuff
	global.data.Time.days_passed ++;
	global.week_day = ++global.week_day % week_days;
	global.data.Time.minutes = 0;
	
	init_day(false);
}

update_time_display();
process_events();

if (room == rDesert && global.data.Time.minutes % 60 == 0) {
	oGame.play_hourly_bgm();	
}

global.day_progress = global.data.Time.minutes / day_mins;

update_listeners();

alarm[0] = minute_steps;