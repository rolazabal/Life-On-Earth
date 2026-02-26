function scr_populate_DayQueue() {
	recurring_events = [
		{
			days: [0, 1, 2, 3, 4, 5, 6],
			time: 8 * 60,
			_script: {
				_id: scr_shop,
				params: [true]
			}
		},
		{
			days: [1, 2, 3, 4, 5],
			time: 22 * 60,
			_script: {
				_id: scr_shop,
				params: [false]
			}
		},
		{
			days: [0, 6],
			time: 20 * 60,
			_script: {
				_id: scr_shop,
				params: [false]
			}
		},
	];
	
	var add_event = function(event) {
		if (array_contains(event.days, global.week_day)) {
				// add event if corresponding week day
				ds_priority_add(global.data.DayQueue, event._script, event.time);
		}
	}
	
	array_foreach(recurring_events, add_event);
}