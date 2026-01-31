function scr_init_town_panels(){
	for (i = 0; i < global.data.Cluster.next_panel_index; i ++) {
		panel = global.data.Cluster.panels[i];
		inst = instance_create_layer(panel._x, panel._y, "Instances", oSolarPanel);
		inst.index = i;
		global.data.Cluster.panels[i]._id = inst;
	}
}