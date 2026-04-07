global.data.Time.minutes = day_mins;
process_events();

global.data.Time.days_passed ++;
global.week_day = ++global.week_day % week_days;
global.data.Time.minutes = 0;
	
init_day(false);
	
update_time_display();