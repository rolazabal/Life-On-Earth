function scr_bot_activity(index, isActive) {
	/*
	global.data.Cluster.bots[index].active = active;
	if (room == rTown) {
		instance_activate_object(global.data.Cluster.bots[index]._id);
		if (active) {
			global.data.Cluster.bots[index]._id.appear();
		} else {
			global.data.Cluster.bots[index]._id.disappear();
		}
	}
	*/
	//var entry = global.data.Cluster.bots[index];
	global.Interface.Bots.set_state(index, isActive);
}