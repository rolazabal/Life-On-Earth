update_pos();

// culling
if (culling) {
	var l_id = layer_get_id("Instances");
	instance_deactivate_layer(l_id);
	
	var camera = view_camera[0];
	var c_x = camera_get_view_x(camera) - CULL_MARGIN;
	var c_y = camera_get_view_y(camera) - CULL_MARGIN;
	
	instance_activate_region(c_x, c_y, CULL_WIDTH, CULL_HEIGHT, true);
}

// depth sorting
with(all) {
	var priority = y;
	
	// special priority cases
	if (object_index == oPlate) {
		priority = -1;
	} else if (object_index == oDrill && state != States.Attack) {
		priority = -2;	
	}
	
	ds_priority_add(global.Interface.Camera.render_queue, id, priority);
}