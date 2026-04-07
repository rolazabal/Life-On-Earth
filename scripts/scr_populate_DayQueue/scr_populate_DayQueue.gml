function scr_populate_DayQueue() {
	ds_priority_clear(global.data.DayQueue);
	
	var recurring_events = [
		{
			days: [0, 1, 2, 3, 4, 5, 6],
			time: 8 * 60,
			_script: {
				_id: scr_set_data,
				params: ["Shop", "open", true]
			}
		},
		{
			days: [0, 1, 2, 3, 4, 5, 6],
			time: 10 * 60,
			_script: {
				_id: scr_set_data,
				params: ["Shop", "house_open", true]
			}
		},
		{
			days: [1, 2, 3, 4, 5],
			time: 22 * 60,
			_script: {
				_id: scr_set_data,
				params: ["Shop", "open", false]
			}
		},
		{
			days: [1, 2, 3, 4, 5],
			time: 23 * 60,
			_script: {
				_id: scr_set_data,
				params: ["Shop", "house_open", false]
			}
		},
		{
			days: [0, 6],
			time: 20 * 60,
			_script: {
				_id: scr_set_data,
				params: ["Shop", "open", false]
			}
		},
		{
			days: [1, 2, 3, 4, 5],
			time: 21 * 60,
			_script: {
				_id: scr_set_data,
				params: ["Shop", "house_open", false]
			}
		},
	];
	
	var add_event = function(event) {
		if (array_contains(event.days, global.week_day)) {
				// add event if corresponding week day
				ds_priority_add(global.data.DayQueue, event._script, event.time);
		}
	}
	
	// add daily events
	array_foreach(recurring_events, add_event);
	
	// add bot activity related events
	var TimeBuckets = {
		early: [300, 1020],
		normal: [720, 1380],
		late: [1320, 300]
	};
	
	var bot_len = array_length(global.data.Cluster.bots);
	for (var i = 0; i < bot_len; i ++) {
		var entry = global.data.Cluster.bots[i];
		if (entry.active == true) {
			ds_priority_add(global.data.DayQueue,
			{
				_id: scr_bot_activity,
				params: [i, false]
			},
			TimeBuckets.late[1]);
			continue;
		}
		var b = round(random_range(0, 2));
		if (b < 1) {
			ds_priority_add(global.data.DayQueue, 
			{
				_id: scr_bot_activity,
				params: [i, true]
			},
			TimeBuckets.early[0]);
			ds_priority_add(global.data.DayQueue, 
			{
				_id: scr_bot_activity,
				params: [i, false]
			},
			TimeBuckets.early[1]);
		} else if (b < 2) {
			ds_priority_add(global.data.DayQueue, 
			{
				_id: scr_bot_activity,
				params: [i, true]
			},
			TimeBuckets.normal[0]);
			ds_priority_add(global.data.DayQueue, 
			{
				_id: scr_bot_activity,
				params: [i, false]
			},
			TimeBuckets.normal[1]);	
		} else {
			ds_priority_add(global.data.DayQueue, 
			{
				_id: scr_bot_activity,
				params: [i, true]
			},
			TimeBuckets.late[0]);
		}
	}
}