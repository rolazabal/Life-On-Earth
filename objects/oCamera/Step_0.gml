update_pos();

// culling
if (culling) {
	var l_id = layer_get_id("Instances");
	instance_deactivate_layer(l_id);
	camera = view_camera[0];
	var c_x = camera_get_view_x(camera) - margin;
	var c_y = camera_get_view_y(camera) - margin;
	instance_activate_region(c_x, c_y, c_w, c_h, true);
}

// depth sorting
with(all) {
	ds_priority_add(oCamera.render_queue, id, y);
}