function scr_move_in(){
	// tell oBots to add bots
	
	// schedule next move in
	var event = {
		day: global.data.Time.days_passed + round(random_range(10, 20)),
		_script: {_id: scr_move_in}
	};
	ds_priority_add(global.data.Milestones, event._script, event.day);
}