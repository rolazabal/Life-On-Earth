camera = view_camera[0];
var view_w = camera_get_view_width(camera);
var view_h = camera_get_view_height(camera);
display_set_gui_size(view_w, view_h);
global.gWidth = display_get_gui_width();
global.gHeight = display_get_gui_height();
//surface_resize(application_surface, view_w, view_h);

target_inst = noone;

margin = 128;
c_w = view_w + margin * 2;
c_h = view_h + margin * 2;

render_queue = ds_priority_create();

culling = true;
outside = false;

x_off = 0;
y_off = 0;

wHeight = 0;
wWidth = 0;
wRatio = view_w / view_h;

dHeight = display_get_height();
dWidth = display_get_width();

update_window_dimensions();

function set_shader(_bool) {
	outside = _bool;
	application_surface_draw_enable(!_bool);
}
set_shader(false);

function disable_culling() {
	culling = false;
	instance_activate_all();
}

function enable_culling() {
	culling = true;	
}

function set_target(inst) {
	target_inst = inst;
	if (!instance_exists(inst)) {
		return;	
	}
	var sprite = inst.sprite_index;
	if (sprite == -1) {
		return;	
	}
	x_off = sprite_get_width(sprite) / 2;
	y_off = sprite_get_height(sprite) / 2;
}

function find_target() {
	if (!instance_exists(target_inst)) {
		return;	
	}
	x = target_inst.x + x_off;
	y = target_inst.y + y_off;
}

adv = 0.25;

function update_pos() {
	if (!instance_exists(target_inst)) {
		return;	
	}
	x = lerp(x, target_inst.x + x_off, adv);
	y = lerp(y, target_inst.y + y_off, adv);
}

function update_window_dimensions() {
	wHeight = window_get_height();
	wWidth = window_get_width();	
}

fullscreen_toggle_delay = 10; // 

function toggle_fullscreen() {
	if (alarm[0] > -1) {
		return;
	}

	var val = window_get_fullscreen();
	window_set_fullscreen(!val);
	global.data.Settings.fullscr = !val;
	scr_write_settings();
	alarm[0] = fullscreen_toggle_delay;	
}

// check if game started in fullscreen
if (global.data.Settings.fullscr && !window_get_fullscreen()) {
	toggle_fullscreen();	
}