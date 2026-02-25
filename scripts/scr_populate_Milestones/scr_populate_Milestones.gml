function scr_populate_Milestones() {
	default_mstones = [
		{day: 10, _script: {_id: scr_test_mile, params: []}},
	];
	
	var add_event = function(event) {
		ds_priority_add(global.data.Milestones, event._script, event.day);
	}
	
	array_foreach(default_mstones, add_event);
}