function init_globals() {
	
	scr_define_bots();
	
	global.data = {
		Player: {
			max_hp: 8,
			hp: 7,
		},
		Time: {
			i_timestamp: 0,
			minutes: 0,
			days_passed: 0,
		},
		Settings: {
			bgm: true,
			sfx: true,
		},
		Resources: {
			rock: 0,
			metal: 0,
			plastic: 0,
		},
		Cluster: {
			bots: [
				{
					type: global.Bots.Skipp,
					active: false,
					_id: -1,
				},
				{
					type: global.Bots.Bingbob,
					active: false,
					_id: -1,
				},
				{
					type: global.Bots.Bingbina,
					active: false,
					_id: -1,
				},
				{
					type: global.Bots.Clancy,
					active: false,
					_id: -1,
				},
				{
					type: global.Bots.Ismal,
					active: false,
					_id: -1,
				},
				{
					type: global.Bots.Marly,
					active: false,
					_id: -1,
				},
			],
			condition: 0.50,
			battery: {type: 0, charge: 500, max_charge: 1000},
			next_panel_index: 2,
			panels: [
				{index: 0, type: 0, efficiency: 50, _x: 512, _y: 448, _id: noone},
				{index: 1, type: 0, efficiency: 55, _x: 608, _y: 448, _id: noone},
			],
			grave: [
				global.Bots.Nigel, // fraus sibling
			],
		},
		DayQueue: ds_priority_create(),
		Desert: {
			day: -7,
			seed: -1,
		},
	};
	
	global.shop_open = false;
	
	global.bgm_queue = ds_queue_create();
	
	global.cur_bgm = -1;
	
	global.Directions = {
		E: point_direction(0, 0, 1, 0),
		NE: point_direction(0, 0, 1, -1),
		N: point_direction(0, 0, 0, -1),
		NW: point_direction(0, 0, -1, -1),
		W: point_direction(0, 0, -1, 0),
		SW: point_direction(0, 0, -1, 1),
		S: point_direction(0, 0, 0, 1),
		SE: point_direction(0, 0, 1, 1)
	};
	
	global.cutscene_queue = ds_priority_create();
	
	global.active_cutscene = noone;
	
	enum PRIORITY {
		LOW = 0,
		MEDIUM = 1,
		HIGH = 2
	}
	
	#macro SAVE_FILE "data.ini"
	
	global.warp = noone;
	
	global.dialogue = [];
	
	global.hourly_songs = [
		{song: bgmLoop4, hour: 0},
		{song: bgmLoop, hour: 5},
		{song: bgmLoop1, hour: 10},
		{song: bgmLoop2, hour: 12},
		{song: bgmLoop5, hour: 16},
		{song: bgmLoop3, hour: 21},
	];
	
}

randomize();

init_globals();

instance_create_layer(0, 0, "Persistent", oCamera);
instance_create_layer(0, 0, "Persistent", oClock);
instance_create_layer(0, 0, "Persistent", oDesert);

function handle_bots() {
	len = array_length(global.data.Cluster.bots);
	for (i = 0; i < len; i ++) {
		bot = global.data.Cluster.bots[i];
		if (bot._id == -1) {
			inst = instance_create_layer(400 + random_range(-64, 64), 400 + random_range(-32, 32), "Instances", oBot);
			inst.index = i;
			global.data.Cluster.bots[i]._id = inst;
			if (!bot.active) {
				inst.disappear();
			}
		} else {
			if (bot.active) {
				bot._id.appear();	
			}
		}
	}	
}

function play_hourly_bgm() {
	// change to just calculate index of current hour into 24 length array
	len = array_length(global.hourly_songs);
	i = 0;
	while (i < len - 1) {
		i ++;
		s_min = global.hourly_songs[i].hour * 60;
		if (global.data.Time.minutes < s_min) {
				i --;
				break;
		}
	}
	scr_play_bgm(global.hourly_songs[i].song);
}

up_latch = 1;
down_latch = 1;
right_latch = 1;
left_latch = 1;

function inputs() {	
	// axis
	h_axis = round(gamepad_axis_value(0, gp_axislh));
	v_axis = round(gamepad_axis_value(0, gp_axislv));
	// held
	global.h_in = (h_axis == 0) ? (keyboard_check(vk_right) - keyboard_check(vk_left)) : h_axis;
	global.v_in = (v_axis == 0) ? (keyboard_check(vk_down) - keyboard_check(vk_up)) : v_axis;
	global.b = keyboard_check(ord("X")) || gamepad_button_check(0, gp_face1);
	// pressed
	global.up_press = keyboard_check_pressed(vk_up) || (up_latch && v_axis < 0);
	global.down_press = keyboard_check_pressed(vk_down) || (down_latch && v_axis > 0);
	global.right_press = keyboard_check_pressed(vk_right) || (right_latch && h_axis > 0);
	global.left_press = keyboard_check_pressed(vk_left) || (left_latch && h_axis < 0);
	global.b_press = keyboard_check_pressed(ord("X")) || gamepad_button_check_pressed(0, gp_face1);
	global.a_press = keyboard_check_pressed(ord("C")) || gamepad_button_check_pressed(0, gp_face2);
	global.y_press = keyboard_check_pressed(ord("Z")) || gamepad_button_check_pressed(0, gp_face3);
	global.x_press = keyboard_check_pressed(ord("S")) || gamepad_button_check_pressed(0, gp_face4);
	global.l_press = gamepad_button_check_pressed(0, gp_shoulderl);
	global.r_press = gamepad_button_check_pressed(0, gp_shoulderr);
	global.start_press = keyboard_check_pressed(vk_space) || gamepad_button_check_pressed(0, gp_start);
	global.select_press = gamepad_button_check_pressed(0, vk_tab);
	// axis stuff
	up_latch = !(v_axis < 0);
	down_latch = !(v_axis > 0);
	right_latch = !(h_axis > 0);
	left_latch = !(h_axis < 0);
}