function scr_handle_panels(){
	for (var i = 0; i < global.data.Cluster.next_panel_index; i ++) {
		var panel = global.data.Cluster.panels[i];
		if (panel._id == noone) {
			var n_y = panel._y + sprite_get_yoffset(global.panel_types[panel.type].sprite);
			var inst = instance_create_layer(panel._x, n_y, "Instances", oSolarPanel);
			inst.index = i;
			inst.refresh();
			global.data.Cluster.panels[i]._id = inst;
		}
	}
}