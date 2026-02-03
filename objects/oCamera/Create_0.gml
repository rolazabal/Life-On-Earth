camera = view_camera[0];
margin = 128;
c_w = camera_get_view_width(camera) + margin * 2;
c_h = camera_get_view_height(camera) + margin * 2;

adv = 0.35;

render_queue = ds_priority_create();

function update_pos(inst) {
	x = lerp(x, inst.x, adv);
	y = lerp(y, inst.y, adv);
}