#macro SAVE_FILE "save.ini"
#macro DESERT_FILE "desert.ini"
#macro SETTINGS_FILE "settings.ini"
#macro SIGNS_FILE_DIAG "SIGNS"
#macro MAX_POPULATION 20
#macro VER_STR "demo"//"beta 3"
	
#macro FISHING_DAY 0 // sunday

function init_globals() {
	// TODO: change variables that dont change to be immutable macros
	global.pad_device = 0;
	
	global.debug = false;
	
	global.week_day = 0;
	
	// define structs
	scr_define_bots();
	scr_define_panels();
	scr_define_items();
	scr_define_treasures();
	
	// clock controlled variables
	global.clock_vars = {
		shop_open: false,
		house_open: true,
		fishing: false,
		easter: false,
		minutes: 0,
	};
	
	// save data object
	global.data = {
		Player: {
			max_hp: 4, // start at 4 max is 6
			hp: 1,
		},
		Inventory: [
			/*{item: global.Items.batteries, quant: 5},
			{item: global.Items.attruff_juice, quant: 20},
			{item: global.Items.bomb, quant: 20},
			{item: global.Items.locator, quant: 20},
			{item: global.Items.bread_crumbs, quant: 30}*/
		],
		Time: {
			session_ts: 0,
			days_passed: 0,
		},
		Settings: {
			bgm: true,
			sfx: true,
			fullscr: true,
			lang_eng: true,
			completed: false,
		},
		Resources: {
			rock: 0,
			metal: 0,
			plastic: 0,
		},
		Reserve: {
			rock: 0,
			metal: 0,
			plastic: 0,
		},
		Cluster: {
			bots: [
				/*{bot: global.Bots.Angel, active: false},
				{bot: global.Bots.Maria, active: false},
				{bot: global.Bots.Carmen, active: false},
				{bot: global.Bots.Victor, active: false}*/
			],
			morale: 0,
			battery: {charge: 10000, max_charge: 10000},
			next_panel_index: 2,
			panels: [
				{type: 0, active: true, efficiency: 80, _x: 96, _y: 576, _id: noone},
				{type: 0, active: true, efficiency: 88, _x: 192, _y: 576, _id: noone},
			],
			grave: [
				//{bot: global.Bots.bot1, day: 0, type: 0},
			],
			lost_item: noone,
		},
		DayQueue: ds_list_create(),
		Milestones: ds_priority_create(),
		Shop: {
			accumulation: 0,
		},
		Progress: {
			treasure: [0, 0, 0, 0, 0, 0, 0],
			has_sword: false,
			dorian_intro: false,
			dorian_shop_tutorial: true,
			bad_end: false,
			dorian_upgrades: 0,
			fish_count: 0,
			linn_intro: true,
			skipp_help: true,
		}
	};
	
	// music
	global.bgm_queue = ds_queue_create();
	global.cur_bgm = -1;
	global.bgm_radio = noone;
	global.cur_amb = -1;
	global.hourly_songs = [
		{song: bgmRondo, hour: 0},
		{song: bgmHarpy, hour: 4 * 60},
		{song: bgmSunnyday, hour: 8 * 60},
		{song: bgmNova, hour: 12 * 60},
		{song: bgmAnthem, hour: 16 * 60},
		{song: bgmFeedback, hour: 20 * 60},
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
	
	enum DIRECTION {
		E = 0,
		NE = 0,
		N = 0,
		NW = 0,
		W = 0,
		SW = 0,
		S = 0,
		SE = 0
	}
	
	// cutscenes
	global.cutscene_queue = ds_priority_create();
	global.active_cutscene = noone;
	enum PRIORITY {
		LOW = 0,
		MEDIUM = 1,
		HIGH = 2
	}
	
	global.Interface = {
		Clock: instance_create_layer(0, 0, "Persistent", oClock),
		Camera: noone,
		Desert: instance_create_layer(0, 0, "Persistent", oDesert),
		Hud: noone,
		Bots: noone,
		Game: object_index,
		Dialogue: instance_create_layer(0, 0, "Persistent", oStrings)
	};
	// load settings
	scr_read_settings();
	
	// set by camera object create
	global.GUI_WIDTH = 356 * 2;
	global.GUI_HEIGHT = 256 * 2;
	
	global.gWidth = global.GUI_WIDTH;
	global.gHeight = global.GUI_HEIGHT;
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
		Magnet: {steps: 60 * 60, store: -1, paused: false, img: 3},
		BuffMagnet: {steps: 60 * 45, store: -1, paused: false, img: 4},
	};
	global.active_effect = noone;
	
	global.ControlLingos = {
		Arcade: {
			a_button: "yellow",
			b_button: "blue",
			y_button: "",
			x_button: "",
			directional: "joystick",
			start: "left joystick"
		},
		Gamepad: {
			a_button: "a",
			b_button: "b",
			y_button: "y",
			x_button: "x",
			directional: "d-pad",
			start: "start button"
		},
		Keyboard: {
			a_button: "z",
			b_button: "x",
			y_button: "n",
			x_button: "m",
			directional: "arrow keys",
			start: "c key"
		},
	};
	global.control_lingo = global.ControlLingos.Keyboard;
	
	// hold menu config
	global.held_initial_steps = 30;
	global.held_steps = 5;
	
	// move ins
	global.move_in_day_min = 3;
	global.move_in_day_max = 5;
	
	global.player_max_health = 6;
	
	//shop
	global.shop_inventories = [
		[
			global.Items.batteries,
			global.Items.hot_juice,
		],
		[
			global.Items.batteries,
			global.Items.hot_juice,
			global.Items.buff_juice,
			global.Items.invisibility_juice,
		],
		[
			global.Items.batteries,
			global.Items.hot_juice,
			global.Items.buff_juice,
			global.Items.invisibility_juice,
			global.Items.mega_batteries,
			global.Items.attract_juice,
		],
		[
			global.Items.batteries,
			global.Items.hot_juice,
			global.Items.buff_juice,
			global.Items.invisibility_juice,
			global.Items.mega_batteries,
			global.Items.attract_juice,
			global.Items.bread_crumbs,
			global.Items.ultra_battery,
		]
	];
	
	global.LINN_LEVEL_THRES = [100, 1000];
	global.LINN_LEVEL_NO = 2;
	
	// objects to deactivate during cutscenes
	global.SCENE_UNWANTED_OBJECTS = [oPlayer, oSentry, oFlame, oDrill, oMaterialMetal, oMaterialPlastic, oMaterialRock, oFlame2];

	global.has_entered_desert = false;
	
	global.DEMO = true;
	
	global.DEMO_TIMER_0 = 30 * 60 * 60;
	global.DEMO_TIMER_1 = 15 * 60 * 60;
	global.DEMO_TIMER_2 = 5 * 60 * 60;
	
	global.demo_stage = 0;
}

function linn_get_level() {
	var i = 0;
	
	while (i < global.LINN_LEVEL_NO) {
		if (global.data.Shop.accumulation < global.LINN_LEVEL_THRES[i]) {
			break;	
		}
		
		i ++;
	}
	
	return i;
}

function get_shop_inventory() {
	if (global.data.Progress.treasure[5] == 2) {
		return global.shop_inventories[3];
	} else if (global.data.Progress.treasure[3] == 2) {
		return global.shop_inventories[2];
	} else if (global.data.Progress.treasure[1] == 2) {
		return global.shop_inventories[1];
	} else {
		return global.shop_inventories[0];
	}
}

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
	var len = array_length(global.hourly_songs);
	var i = 0;
	while (i < len - 1) {
		i ++;
		var s_min = global.hourly_songs[i].hour;
		if (global.clock_vars.minutes < s_min) {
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
	h_axis = round(gamepad_axis_value(global.pad_device, gp_axislh));
	v_axis = round(gamepad_axis_value(global.pad_device, gp_axislv));
	// held
	global.h_in = (h_axis == 0) ? 
		((keyboard_check(vk_right) || gamepad_button_check(global.pad_device, gp_padr))
		- (keyboard_check(vk_left) || gamepad_button_check(global.pad_device, gp_padl)))
	:
		h_axis;
	global.v_in = (v_axis == 0) ?
		((keyboard_check(vk_down) || gamepad_button_check(global.pad_device, gp_padd))
		- (keyboard_check(vk_up) || gamepad_button_check(global.pad_device, gp_padu)))
	:
		v_axis;
	
	var b_button = ord("X");//ord("M");
	var a_button = ord("Z");//ord("N");
	
	global.b = keyboard_check(b_button) || gamepad_button_check(global.pad_device, gp_face1);
	global.a = keyboard_check(a_button) || gamepad_button_check(global.pad_device, gp_face2);
	global.pad_x = keyboard_check(ord("M")) || gamepad_button_check(global.pad_device, gp_face4);
	global.pad_y = keyboard_check(ord("N")) || gamepad_button_check(global.pad_device, gp_face3);
	// pressed
	global.up_press = keyboard_check_pressed(vk_up) || gamepad_button_check_pressed(global.pad_device, gp_padu) || (up_latch && v_axis < 0);
	global.down_press = keyboard_check_pressed(vk_down) || gamepad_button_check_pressed(global.pad_device, gp_padd) || (down_latch && v_axis > 0);
	global.right_press = keyboard_check_pressed(vk_right) || gamepad_button_check_pressed(global.pad_device, gp_padr) || (right_latch && h_axis > 0);
	global.left_press = keyboard_check_pressed(vk_left) || gamepad_button_check_pressed(global.pad_device, gp_padl) || (left_latch && h_axis < 0);
	global.b_press = keyboard_check_pressed(b_button) || gamepad_button_check_pressed(global.pad_device, gp_face1);
	global.a_press = keyboard_check_pressed(a_button) || gamepad_button_check_pressed(global.pad_device, gp_face2);
	global.x_press = keyboard_check_pressed(ord("M")) || gamepad_button_check_pressed(global.pad_device, gp_face4);
	global.y_press = keyboard_check_pressed(ord("N")) || gamepad_button_check_pressed(global.pad_device, gp_face3);
	global.start_press = keyboard_check_pressed(ord("C")) || /*keyboard_check_pressed(ord("W")) || keyboard_check_pressed(ord("A")) || keyboard_check_pressed(ord("S")) || keyboard_check_pressed(ord("D")) ||*/ gamepad_button_check_pressed(global.pad_device, gp_start);
	// axis stuff
	up_latch = !(v_axis < 0);
	down_latch = !(v_axis > 0);
	right_latch = !(h_axis > 0);
	left_latch = !(h_axis < 0);
}

DORIAN_INTRO_PANEL = [288, 576, 0];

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
	
	//DEMO
	if (global.DEMO && global.demo_stage == 1) {
		alarm[1] = 1;
	}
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

BAD_END_THRES = 90;

function start_session() {
	global.data.Time.session_ts = date_current_datetime();
	// create clock dependent interfaces
	global.Interface.Hud = instance_create_layer(0, 0, "Persistent", oHud);
	global.Interface.Bots =  instance_create_layer(0, 0, "Persistent", oBots);
	
	global.Interface.Clock.add_listener(global.Interface.Desert);
	// load save
	var save_val = scr_load_save(global.data.Time.session_ts);
	
	if (save_val == noone) {
		global.Interface.Bots.init_random_bots();
		
		global.Interface.Clock.start_time_session(save_val);
		
		scene_generic(oSceneIntro);
	} else if (BAD_END_THRES < save_val[0] || (global.debug && keyboard_check(ord("B")))) {
		global.Interface.Clock.start_time_session(save_val);
		
		bad_ending();
		
		scene_generic(oSceneContinue);
	} else {
		global.Interface.Clock.start_time_session(save_val);
		
		//scr_save_game();
		
		scene_generic(oSceneContinue);
	}
	
	if (global.DEMO) {
		alarm[1] = global.DEMO_TIMER_0;	
	}
}

function hurt_player(damage) {
	global.data.Player.hp -= damage;
	global.data.Player.hp = clamp(global.data.Player.hp, 0, global.data.Player.max_hp);
	// check gameover
	if (global.data.Player.hp < 1 && !global.debug) {
		scene_generic(oSceneGameover);	
	}
}

function collect_treasure(index) {
	global.data.Progress.treasure[index] = 1;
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
	return global.clock_vars.minutes / global.Interface.Clock.day_mins;
}

function add_event(event) {
	if (struct_exists(event, "days") && !array_contains(event.days, global.week_day)) {
		return;
	}
	// add event if corresponding week day
	var i = 0;
				
	var len = ds_list_size(global.data.DayQueue);
				
	while (i < len) {
		var cur = ds_list_find_value(global.data.DayQueue, i);
					
		if (cur.time < event.time) {
			i ++;
			continue;
		}
					
		break;
	}
				
	ds_list_insert(global.data.DayQueue, i, {
		time: event.time,
		_id: event._id,
		params: event.params,
	});
}

function can_afford_cost(cost) {
	var c_list = struct_get_names(cost);
	var len = array_length(c_list);
	
	for (var i = 0; i < len; i ++) {
		if (global.data.Resources[$ c_list[i]] < cost[$ c_list[i]]) {
			return false;	
		}
	}
	
	return true;
}

function deduct_cost(cost, shopAccumulate) {
	var c_list = struct_get_names(cost);
	var len = array_length(c_list);
	
	for (var i = 0; i < len; i ++) {
		var amount = cost[$ c_list[i]];
		
		global.data.Resources[$ c_list[i]] -= amount;
		
		if (shopAccumulate) {
			global.data.Shop.accumulation += amount;
		}
	}
}

function return_lost_item() {
	global.Interface.Bots.boost_morale(global.Interface.Bots.return_lost_item_morale_boost);
	
	global.data.Cluster.lost_item = noone;
		
	var index = inventory_has_item(global.Items.lost_item);
	
	if (index == -1) {
		return;	
	}
	
	array_delete(global.data.Inventory, index, 1);	
}

randomize();

init_globals();

inputs();

function inventory_add_item(item, quantity) {
	var index = inventory_has_item(item);
	
	if (index != -1) {
		global.data.Inventory[index].quant += quantity;
		return;
	}
	
	var slot = {
		item: item,
		quant: quantity
	};
	
	array_push(global.data.Inventory, slot);
}

function inventory_remove_item(slot_index) {
	var slot = global.data.Inventory[slot_index];
	
	if (slot.quant < 2) {
		array_delete(global.data.Inventory, slot_index, 1);
			
		return true;
	}
		
	slot.quant --;
		
		
	return false;
}

/// @desc: returns slot number if found, -1 if not found
function inventory_has_item(item) {
	//var len = array_length(slot_inventory);
	var len = array_length(global.data.Inventory);
	
	for (var i = 0; i < len; i ++) {
		//var slot = slot_inventory[i];
		var slot = global.data.Inventory[i];
		
		if (slot.item == item) {
			return i;	
		}
	}
	
	return -1;	
}

function bad_ending() {
	global.data.Progress.bad_end = true;
	
	var b_len = array_length(global.data.Cluster.bots);
			
	repeat (b_len) {
		// bury all bots
		global.Interface.Bots.bury_bot(0);	
	}
	
	// get rid of move ins
	ds_queue_clear(global.Interface.Bots.move_in_queue);
	
	// fix clock vars
	global.clock_vars.shop_open = true;
	global.clock_vars.house_open = true;
}