function init_globals() {
	
	// define structs
	scr_define_bots();
	scr_define_panels();
	scr_define_items();
	scr_define_treasures();
	
	// save data object
	global.data = {
		Player: {
			max_hp: 6,
			hp: 1,
		},
		Inventory: [],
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
			rock: 10000000,
			metal: 10000000000,
			plastic: 10000000000000,
		},
		Cluster: {
			bots: [
				{bot: global.Bots.Angel, active: false},
				{bot: global.Bots.Maria, active: false},
				{bot: global.Bots.Carmen, active: false},
				{bot: global.Bots.Victor, active: false}
			],
			battery: {type: 0, charge: 749, max_charge: 1000},
			next_panel_index: 2,
			panels: [
				{type: 0, active: true, efficiency: 80, _x: 192, _y: 576, _id: noone},
				{type: 0, active: true, efficiency: 88, _x: 288, _y: 576, _id: noone},
			],
			grave: [
				//{bot: global.Bots.bot1, day: 0, type: 0},
			],
		},
		DayQueue: ds_priority_create(),
		Milestones: ds_priority_create(),
		Shop: {
			accumulation: 0,
			open: false,
			house_open: false,
		},
		Progress: {
			locked_treasures: [0, 1, 2,3,4,5,6],
			has_sword: true,
			arrival: true,
			dorian_intro: true,
			unlock1: false,
			unlock2: false,
			unlock3: false,
			unlock4: false,
			unlock5: false,
			unlock6: false,
			unlock7: false,
		}
	};
	
	// music
	global.bgm_queue = ds_queue_create();
	global.cur_bgm = -1;
	global.bgm_radio = noone;
	global.cur_amb = -1;
	global.hourly_songs = [
		{song: bgmRondo, hour: 0},
		{song: bgmHarpy, hour: 4},
		{song: bgmSunnyday, hour: 8},
		{song: bgmNova, hour: 12},
		{song: bgmAnthem, hour: 16},
		{song: bgmFeedback, hour: 20},
	];
	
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
	
	// cutscenes
	global.cutscene_queue = ds_priority_create();
	global.active_cutscene = noone;
	enum PRIORITY {
		LOW = 0,
		MEDIUM = 1,
		HIGH = 2
	}
	
	#macro SAVE_FILE "save.ini"
	#macro DESERT_FILE "desert.ini"
	#macro MAX_POPULATION 20
	#macro VER_STR "beta 2"
	
	global.Interface = {
		Clock: instance_create_layer(0, 0, "Persistent", oClock),
		Camera: noone,
		Desert: instance_create_layer(0, 0, "Persistent", oDesert),
		Hud: noone,
		Bots: noone,
	};
	
	// set by camera object create
	global.gWidth = 0;
	global.gHeight = 0;
	global.Interface.Camera = instance_create_layer(0, 0, "Persistent", oCamera);
	
	// textbox
	global.textbox_x1 = 22;
	global.textbox_y1 = global.gHeight * (3/5);
	global.textbox_x2 = global.gWidth - 22;
	global.textbox_y2 = global.gHeight - 22;
	
	global.Effects = {
		Invisible: {steps: 60 * 15, store: -1, paused: false, img: 1},
		Buff: {steps: 60 * 30, store: -1, paused: false, img: 0},
		HeatResist: {steps: 3600 * 2, store: -1, paused: false, img: 2},
		Magnet: {steps: 60 * 60, store: -1, paused: false, img: 3}
	};
	global.active_effect = noone;
	
}

randomize();

init_globals();

function handle_panels() {
	for (var i = 0; i < global.data.Cluster.next_panel_index; i ++) {
		var panel = global.data.Cluster.panels[i];
		if (panel._id == noone) {
			// this line could cause issues with upgrades
			var n_y = panel._y;// + sprite_get_yoffset(global.panel_types[panel.type].sprite);
			var inst = instance_create_layer(panel._x, n_y, "Instances", oSolarPanel);
			inst.index = i;
			inst.refresh();
			global.data.Cluster.panels[i]._id = inst;
		}
	}
}

function play_hourly_bgm() {
	// change to just calculate index of current hour into 24 length array
	var len = array_length(global.hourly_songs);
	var i = 0;
	while (i < len - 1) {
		i ++;
		var s_min = global.hourly_songs[i].hour * 60;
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
	global.b = keyboard_check(ord("M")) || gamepad_button_check(0, gp_face1);
	// pressed
	global.up_press = keyboard_check_pressed(vk_up) || (up_latch && v_axis < 0);
	global.down_press = keyboard_check_pressed(vk_down) || (down_latch && v_axis > 0);
	global.right_press = keyboard_check_pressed(vk_right) || (right_latch && h_axis > 0);
	global.left_press = keyboard_check_pressed(vk_left) || (left_latch && h_axis < 0);
	global.b_press = keyboard_check_pressed(ord("M")) || gamepad_button_check_pressed(0, gp_face1);
	global.a_press = keyboard_check_pressed(ord("N")) || gamepad_button_check_pressed(0, gp_face2);
	//global.y_press = keyboard_check_pressed(ord("Z")) || gamepad_button_check_pressed(0, gp_face3);
	//global.x_press = keyboard_check_pressed(ord("S")) || gamepad_button_check_pressed(0, gp_face4);
	//global.l_press = gamepad_button_check_pressed(0, gp_shoulderl);
	//global.r_press = gamepad_button_check_pressed(0, gp_shoulderr);
	global.start_press = keyboard_check_pressed(ord("X")) || gamepad_button_check_pressed(0, gp_start);
	//global.select_press = gamepad_button_check_pressed(0, vk_tab);
	// axis stuff
	up_latch = !(v_axis < 0);
	down_latch = !(v_axis > 0);
	right_latch = !(h_axis > 0);
	left_latch = !(h_axis < 0);
}

function create_solar_panel(_x, _y, type) {
	// add solar panel
	var panel = {
		type: type,
		active: false,
		efficiency: 100,
		_x: _x,
		_y: _y,
		_id: noone
	};
	array_push(global.data.Cluster.panels, panel);
	global.data.Cluster.next_panel_index ++;
	// add milestone
	var milestone = {
		_id: scr_activate_panel,
		params: [global.data.Cluster.next_panel_index - 1]
	};
	ds_priority_add(global.data.Milestones, milestone, global.data.Time.days_passed + 1);
}

function upgrade_solar_panel(index) {
	var panel = global.data.Cluster.panels[index];
	if (panel.type > 2) {
		return;	
	}
	panel.type += 1;
	panel.active = false;
	panel.efficiency = 100;
	if (instance_exists(panel._id)) {
		panel._id.refresh();	
	}
	var milestone = {
		_id: scr_activate_panel,
		params: [index]
	};
	ds_priority_add(global.data.Milestones, milestone, global.data.Time.days_passed + 1);
}

function start_session() {
	global.data.Time.i_timestamp = date_current_datetime();
	// create clock dependent interfaces
	global.Interface.Hud = instance_create_layer(0, 0, "Persistent", oHud);
	global.Interface.Bots =  instance_create_layer(0, 0, "Persistent", oBots);
	// load save
	var save_val = scr_load_save(global.data.Time.i_timestamp);
	global.Interface.Clock.start_time_session(save_val);
	if (save_val == noone) {
		scene_generic(oSceneIntro);
	} else {
		scene_generic(oSceneContinue);
	}
}

function hurt_player(damage) {
	global.data.Player.hp -= damage;
	global.data.Player.hp = clamp(global.data.Player.hp, 0, global.data.Player.max_hp);
	// check gameover
	if (global.data.Player.hp < 1) {
		scene_generic(oSceneGameover);	
	}
	
	with (oPlayer) {
		alarm[Alarms.Hurt.index] = Alarms.Hurt.steps;	
	}
}

function collect_treasure(index) {
	array_push(global.data.Progress.locked_treasures, index);
}

function toggle_bgm() {
	global.data.Settings.bgm = !global.data.Settings.bgm;
	if (global.data.Settings.bgm) {
		if (global.cur_bgm == -1) {
			return;
		}
		audio_play_sound(global.cur_bgm, 2, true);
		return;
	}
	audio_stop_sound(global.cur_bgm);
}

function toggle_sfx() {
	global.data.Settings.sfx = !global.data.Settings.sfx;
	if (global.data.Settings.sfx && global.cur_amb != -1) {
		scr_play_ambience(global.cur_amb);
	} else {
		audio_stop_sound(global.cur_amb);
	}
}

function get_battery_pct() {
	return global.data.Cluster.battery.charge / global.data.Cluster.battery.max_charge;
}

function set_effect(effect) {
	if (global.active_effect != noone) {
		return false;	
	}
	global.active_effect = effect;
	alarm[0] = global.active_effect.steps;
	return true;
}

function get_day_pct() {
	return global.data.Time.minutes / global.Interface.Clock.day_mins;
}

intro_sequence = false;