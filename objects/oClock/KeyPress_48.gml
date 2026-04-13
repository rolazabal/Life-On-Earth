process_energy(day_mins - global.data.Time.minutes);

global.data.Time.minutes = day_mins;
process_events();

global.data.Time.days_passed ++;
global.week_day = ++global.week_day % week_days;

init_day(false);

global.data.Time.minutes = 12 * 60;
process_energy(global.data.Time.minutes);

process_events();

update_time_display();

if (room == rDesert && global.data.Time.minutes % 60 == 0) {
	oGame.play_hourly_bgm();	
}

//global.day_progress = global.data.Time.minutes / day_mins;

update_listeners();

alarm[0] = minute_steps;