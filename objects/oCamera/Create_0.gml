camera = view_camera[0];
var view_w = camera_get_view_width(camera);
var view_h = camera_get_view_height(camera);
display_set_gui_size(view_w, view_h);
	global.gWidth = display_get_gui_width();
	global.gHeight = display_get_gui_height();
surface_resize(application_surface, view_w, view_h);
window_set_size(1068, 768);

margin = 128;
c_w = view_w + margin * 2;
c_h = view_h + margin * 2;

render_queue = ds_priority_create();

culling = true;
outside = false;

function set_shader(_bool) {
	outside = _bool;
	application_surface_draw_enable(!_bool);
}
set_shader(false);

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