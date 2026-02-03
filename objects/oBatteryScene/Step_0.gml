if (global.start_press) {
	if (cursor.buildable) {
		p = instance_create_layer(cursor.x, cursor.y, "Instances", oSolarPanel);
		array_push(global.data.Cluster.panels, {type: 0, efficiency: 100, _x: p.x, _y: p.y, _id: p});
		p.index = global.data.Cluster.next_panel_index ++;
		instance_activate_layer("Instances");
		instance_destroy(cursor);
		instance_activate_object(oPlayer);
		event_inherited();
	}
}