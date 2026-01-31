function scr_bot_activity(index, active){
	global.data.Cluster.bots[index].active = active;
	if (room == rTown) {
		if (active) {
			global.data.Cluster.bots[index]._id.appear();
		} else {
			global.data.Cluster.bots[index]._id.disappear();
		}
	}
}