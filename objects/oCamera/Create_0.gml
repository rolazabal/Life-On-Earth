camera = view_camera[0];
margin = 128;
c_w = camera_get_view_width(camera) + margin * 2;
c_h = camera_get_view_height(camera) + margin * 2;

render_queue = ds_priority_create();

culling = true;

function disable_culling() {
	culling = false;
}

function enable_culling() {
	culling = true;	
}

target_inst = oPlayer;

function set_target(inst) {
	target_inst = inst;
}

function find_target() {
	if (!instance_exists(target_inst)) {
		return;	
	}
	x = target_inst.x;
	y = target_inst.y;
}

adv = 0.35;

function update_pos() {
	if (!instance_exists(target_inst)) {
		return;	
	}
	x = lerp(x, target_inst.x, adv);
	y = lerp(y, target_inst.y, adv);
}