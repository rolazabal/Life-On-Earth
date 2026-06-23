function scr_populate_DayQueue() {
	ds_list_clear(global.data.DayQueue);
	
	var recurring_events = [
		{
			days: [0, 1, 2, 3, 4, 5, 6],
			time: 8 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Shop", "open", true]
			//}
		},
		{
			days: [0, 1, 2, 3, 4, 5, 6],
			time: 10 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Shop", "house_open", true]
			//}
		},
		{
			days: [1, 2, 3, 4, 5],
			time: 22 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Shop", "open", false]
			//}
		},
		{
			days: [1, 2, 3, 4, 5],
			time: 23 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Shop", "house_open", false]
			//}
		},
		{
			days: [0, 6],
			time: 20 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Shop", "open", false]
			//}
		},
		{
			days: [0, 6],
			time: 21 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Shop", "house_open", false]
			//}
		},
		{
			days: [0],
			time: 8 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Cluster", "fishing", true]
			//}
		},
		{
			days: [0],
			time: 17 * 60,
			//_script: {
				_id: scr_set_data,
				params: ["Cluster", "fishing", false]
			//}
		},
	];
	
	// add daily events
	array_foreach(recurring_events, global.Interface.Game.add_event)
	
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
			/*ds_priority_add(global.data.DayQueue,
			{
				_id: scr_bot_activity,
				params: [i, false]
			},
			TimeBuckets.late[1]);*/
			global.Interface.Game.add_event({
				time: TimeBuckets.late[1],
				_id: scr_bot_activity,
				params: [i, false]
			});
			continue;
		}
		var b = round(random_range(0, 2));
		if (b < 1) {
			global.Interface.Game.add_event({
				time: TimeBuckets.early[0],
				_id: scr_bot_activity,
				params: [i, true]
			});
			global.Interface.Game.add_event({
				time: TimeBuckets.early[1],
				_id: scr_bot_activity,
				params: [i, false]
			});
		} else if (b < 2) {
			global.Interface.Game.add_event({
				time: TimeBuckets.normal[0],
				_id: scr_bot_activity,
				params: [i, true]
			});
			global.Interface.Game.add_event({
				time: TimeBuckets.normal[1],
				_id: scr_bot_activity,
				params: [i, false]
			});
		} else {
			global.Interface.Game.add_event({
				time: TimeBuckets.late[0],
				_id: scr_bot_activity,
				params: [i, true]
			});
		}
	}
}