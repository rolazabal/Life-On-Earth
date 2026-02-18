function scr_handle_panels(){
	for (var i = 0; i < global.data.Cluster.next_panel_index; i ++) {
		var panel = global.data.Cluster.panels[i];
		if (panel._id == noone) {
			var inst = instance_create_layer(panel._x, panel._y, "Instances", oSolarPanel);
			inst.index = i;
			global.data.Cluster.panels[i]._id = inst;
		}
	}
}