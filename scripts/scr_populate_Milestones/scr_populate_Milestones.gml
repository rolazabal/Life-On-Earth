function scr_populate_Milestones() {
	default_mstones = [
		/*{
			day: 0,
			_script: {_id: scr_set_data, params: ["Progress", "treasure1_struct", true]}
		},*/
		{
			day: round(random_range(global.move_in_day_min, global.move_in_day_max)),
			_script: {_id: scr_move_in, params: []}
		},
	];
	
	var add_event = function(event) {
		ds_priority_add(global.data.Milestones, event._script, event.day);
	}
	
	array_foreach(default_mstones, add_event);
}