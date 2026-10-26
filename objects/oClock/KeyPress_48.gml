if (!global.debug) {
	exit;	
}

process_energy(day_mins - global.clock_vars.minutes + 1);

global.clock_vars.minutes = day_mins;

process_events();

var new_day = (++ global.clock_vars.minutes > day_mins);

if (new_day) {
	// process new day stuff
	global.data.Time.days_passed ++;
	global.week_day = ++global.week_day % week_days;
	global.clock_vars.minutes = 0;
	
	global.Interface.Bots.death();
	
	init_day(false);
}

//process_energy(1);

process_events();

update_time_display();

update_listeners(new_day);

if (room == rDesert && global.clock_vars.minutes % 60 == 0) {
	oGame.play_hourly_bgm();	
}

alarm[0] = minute_steps;