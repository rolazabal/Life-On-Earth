var camera = view_camera[0];
global.GUI_HEIGHT = camera_get_view_height(camera);
global.GUI_WIDTH = camera_get_view_width(camera);

// purge gHeight and gWidth
global.gHeight = global.GUI_HEIGHT;
global.gWidth = global.GUI_WIDTH;

WINDOW_HEIGHT = global.GUI_HEIGHT * 2;
WINDOW_WIDTH = global.GUI_WIDTH * 2;
DISPLAY_HEIGHT = display_get_height();
DISPLAY_WIDTH = display_get_width();
CULL_MARGIN = 128;
CULL_WIDTH = global.GUI_WIDTH + CULL_MARGIN * 2;
CULL_HEIGHT = global.GUI_HEIGHT + CULL_MARGIN * 2;
PICTURE_RATIO = global.GUI_WIDTH / global.GUI_HEIGHT;
LERP_AMT = 0.25;
FS_TOGGLE_DELAY = 10;

target_inst = noone;
x_off = 0;
y_off = 0;

render_queue = ds_priority_create();

culling = true;
outside = false;

flame_radio = noone;
flame_rendered = false;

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

function update_pos() {
	if (!instance_exists(target_inst)) {
		return;	
	}
	
	x = lerp(x, target_inst.x + x_off, LERP_AMT);
	y = lerp(y, target_inst.y + y_off, LERP_AMT);
}

function toggle_fullscreen() {
	if (alarm[0] > -1) {
		return;
	}

	var val = window_get_fullscreen();
	window_set_fullscreen(!val);
	global.data.Settings.fullscr = !val;
	
	scr_write_settings();
	
	alarm[0] = FS_TOGGLE_DELAY;	
	
	if (val) {
		window_set_size(WINDOW_WIDTH, WINDOW_HEIGHT);	
	}
}

// set gui size
display_set_gui_size(global.GUI_WIDTH, global.GUI_HEIGHT);

// set window size
window_set_size(WINDOW_WIDTH, WINDOW_HEIGHT);

// check if game started in fullscreen
if (global.data.Settings.fullscr && !window_get_fullscreen()) {
	toggle_fullscreen();	
}