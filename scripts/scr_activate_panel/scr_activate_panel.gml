function scr_activate_panel(index) {
	if (global.data.Progress.bad_end) {
		return;	
	}
	
	global.data.Cluster.panels[index].active = true;
	/*
	var panel = global.data.Cluster.panels[index]._id;
	if (instance_exists(panel)) {
		panel.refresh();	
	}*/
}