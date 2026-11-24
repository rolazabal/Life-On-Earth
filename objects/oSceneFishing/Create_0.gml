// Inherit the parent event
event_inherited();

CAM_Y_OFFSET = 40;

target_npc = noone;

fisher_x = 320 - 48;
fisher_y = 224 - 32;
fisher = noone;

fade_steps = 30;

c_box = noone;
t_box = noone;

choice_width = 96;

radio = noone;

t_x1 = global.textbox_x1;
t_y1 = global.textbox_y1;
t_x2 = global.textbox_x2 - choice_width;
t_y2 = global.textbox_y2;

c_x1 = t_x2;
c_y1 = t_y1;
c_x2 = t_x2 + choice_width;
c_y2 = t_y2;

States = {
	consent: 0,
	game: 2,
	reel: 3,
	done: 4,
	bye: 5,
};
state = States.consent;

alarm_index = 2;
Alarms = {
	game: 2,
};

button_sets = [
	[
		{
		_x: -64,
		_y: 0,
		text: "Z",
		key_held: "a",
		key_press: "a_press"
		},
		{
			_x: -32,
			_y: 0,
			text: "X",
			key_held: "b",
			key_press: "b_press"
		},
		{
			_x: 32,
			_y: 0,
			text: "N",
			key_held: "pad_y",
			key_press: "y_press"
		},
		{
			_x: 64,
			_y: 0,
			text: "M",
			key_held: "pad_x",
			key_press: "x_press"
		}
	],
	[
		{
			_x: 40,
			_y: 0,
			text: "A",
			key_held: "a",
			key_press: "a_press"
		},
		{
			_x: 0,
			_y: 32,
			text: "B",
			key_held: "b",
			key_press: "b_press"
		},
		{
			_x: -40,
			_y: 0,
			text: "Y",
			key_held: "pad_y",
			key_press: "y_press"
		},
		{
			_x: 0,
			_y: -32,
			text: "X",
			key_held: "pad_x",
			key_press: "x_press"
		}
	],
];

buttons = button_sets[(global.control_lingo == global.ControlLingos.Keyboard) ? 0 : 1];
b_len = array_length(buttons);

start_delay = 120;

track_pos = -1;
was_hit = false;

points = 0;

messages = [];
grav = .25;

draw_x = global.gWidth / 2;
draw_y = global.gHeight + 64;
button_gui_lerp = .10;
button_gui_y = (global.gHeight / 2) - 64 + CAM_Y_OFFSET;
ring_step_offset = 4; // rings will hug their buttons for this many frames

function new_level() {
	return {
		track: [],
		track_len: 0,
		total_time: 0
	};
}

Awards = {
	perfect: {
		amt: 10,
		msg: "PERFECT!",
		sfx: sfxPositive
	},
	good: {
		amt: 8,
		msg: "GOOD!",
		sfx: sfxPositive,
	},
	okay: {
		amt: 5,
		msg: "EARLY!",
		sfx: sfxPickup,
	},
	bad: {
		amt: 1,
		msg: "TOO EARLY!",
		sfx: sfxCursor
	}
};

function level_add_input(level, delay_steps, button_index) {
	var input = {
		steps: delay_steps,
		index: button_index
	};
	array_push(level.track, input);
	
	level.track_len ++;
	level.total_time += delay_steps;
}

level = noone;
difficulty = 0;

DIFFICULTIES = [
	{
		THRES: 5,
		NEXT: 1,
		LEVELS: [],
		PRIZES: [
			[
				{item: global.Items.battery, weight: 2},
				{item: global.Items.batteries, weight: 1}
			],
			[
				{item: global.Items.batteries, weight: 1},
			],
			[
				{item: global.Items.buff_juice, weight: 1},
				{item: global.Items.batteries, weight: 4},
				{item: global.Items.hot_juice, weight: 1}
			],
			[
				{item: global.Items.buff_juice, weight: 2},
				{item: global.Items.batteries, weight: 2},
				{item: global.Items.hot_juice, weight: 2}
			]
		],
	},
	{
		THRES: 20,
		NEXT: 2,
		LEVELS: [],
		PRIZES: [
			[
				{item: global.Items.battery, weight: 1},
				{item: global.Items.batteries, weight: 2}
			],
			[
				{item: global.Items.buff_juice, weight: 1},
				{item: global.Items.hot_juice, weight: 1},
				{item: global.Items.batteries, weight: 4}
			],
			[
				{item: global.Items.invisibility_juice, weight: 1},
				{item: global.Items.buff_juice, weight: 2},
				{item: global.Items.batteries, weight: 1},
				{item: global.Items.hot_juice, weight: 2}
			],
			[
				{item: global.Items.invisibility_juice, weight: 2},
				{item: global.Items.buff_juice, weight: 2},
				{item: global.Items.batteries, weight: 2},
				{item: global.Items.hot_juice, weight: 2},
				{item: global.Items.mega_batteries, weight: 1},
			]
		],
	},
	{
		THRES: 0,
		NEXT: 2,
		LEVELS: [],
		PRIZES: [
			[
				{item: global.Items.invisibility_juice, weight: 1},
				{item: global.Items.buff_juice, weight: 2},
				{item: global.Items.batteries, weight: 1},
				{item: global.Items.hot_juice, weight: 2}
			],
			[
				{item: global.Items.invisibility_juice, weight: 2},
				{item: global.Items.buff_juice, weight: 2},
				{item: global.Items.batteries, weight: 2},
				{item: global.Items.hot_juice, weight: 2},
				{item: global.Items.mega_batteries, weight: 1},
			],
			[
				{item: global.Items.invisibility_juice, weight: 2},
				{item: global.Items.attract_juice, weight: 2},
				{item: global.Items.buff_juice, weight: 1},
				{item: global.Items.hot_juice, weight: 1},
				{item: global.Items.mega_batteries, weight: 2},
				{item: global.Items.ultra_battery, weight: 1}
			],
			[
				{item: global.Items.invisibility_juice, weight: 2},
				{item: global.Items.attract_juice, weight: 2},
				{item: global.Items.ultra_battery, weight: 2},
			]
		],
	},
];

scr_define_fishing_levels();

/*
levels = [];
level = noone;

var lev = new_level();
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 1);
level_add_input(lev, 50, 2);
level_add_input(lev, 50, 3);
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 1);
level_add_input(lev, 50, 2);
level_add_input(lev, 50, 3);
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 1);
level_add_input(lev, 50, 2);
level_add_input(lev, 50, 3);
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 0);
level_add_input(lev, 50, 1);
level_add_input(lev, 50, 2);
level_add_input(lev, 50, 3);
level_add_input(lev, 50, 0);

array_push(levels, lev);

lev = new_level();
level_add_input(lev, 50, 0);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 0);
level_add_input(lev, 20, 3);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 2);
level_add_input(lev, 20, 3);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 0);
level_add_input(lev, 20, 3);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 2);
level_add_input(lev, 20, 3);

array_push(levels, lev);

lev = new_level();

level_add_input(lev, 50, 0);
level_add_input(lev, 50, 1);
level_add_input(lev, 50, 2);
level_add_input(lev, 50, 3);
level_add_input(lev, 30, 0);
level_add_input(lev, 30, 0);
level_add_input(lev, 30, 0);
level_add_input(lev, 30, 0);
level_add_input(lev, 30, 3);
level_add_input(lev, 30, 3);
level_add_input(lev, 30, 3);
level_add_input(lev, 30, 3);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 1);
level_add_input(lev, 30, 2);
level_add_input(lev, 30, 2);
level_add_input(lev, 30, 2);
level_add_input(lev, 30, 2);

array_push(levels, lev);
*/

FRAMES_PERFECT = 5;
FRAMES_GOOD = 8;
FRAMES_OKAY = 15;

function award_points() {
	var award = Awards.bad;
	
	if (alarm[alarm_index] <= FRAMES_PERFECT) {
		award = Awards.perfect;
	} else if (alarm[alarm_index] <= FRAMES_GOOD) {
		award = Awards.good;
	} else if (alarm[alarm_index] <= FRAMES_OKAY) {
		award = Awards.okay;
	}
	
	scr_play_sfx(award.sfx);
	points += award.amt;
	new_message(award.msg);
}

function miss() {
	scr_play_sfx(sfxNegative);
	new_message("MISS!", c_red);
}

function new_message(text, color = c_white) {
	var msg_obj = {
		_x: draw_x,
		_y: draw_y,
		xspd: random_range(-2, 2),
		yspd: -4,
		text: text,
		color: color,
	};
	
	array_push(messages, msg_obj);
}

run_time = 0;

function init_game() {
	// determine difficulty
	while (global.data.Progress.fish_count >= DIFFICULTIES[difficulty].THRES) {
		difficulty = DIFFICULTIES[difficulty].NEXT;
		
		if (difficulty == 2) {
			break;	
		}
	}
	
	// roll for level
	var l_len = array_length(DIFFICULTIES[difficulty].LEVELS);
	var r = round(random_range(0, l_len - 1));
	
	level = DIFFICULTIES[difficulty].LEVELS[r];
	
	// initialize vars
	track_pos = -1;
	was_hit = false;
	points = 0;

	alarm[alarm_index] = start_delay;
	alarm[3] = level.total_time;
	
	state = States.game;
	
	run_time = 0;
}

function alarm_code() {
	if (track_pos >= 0) {
		if (!was_hit) {
			miss();
		}
		
		run_time += level.track[track_pos].steps;
	}
	
	track_pos ++;
	
	if (track_pos >= level.track_len) {
		fisher.do_anim(fisher.Animations.reel);
		seq ++;
		
		// TODO: make this one calc
		var pct = points / (level.track_len * Awards.perfect.amt);
		if (pct >= 0.95) {
			scr_play_sfx(sfxReel);
		} else if (pct >= .80) {
			scr_play_sfx(sfxReelGood);
		} else if (pct >= .5) {
			scr_play_sfx(sfxReelOkay);
		} else {
			scr_play_sfx(sfxReelBad);
		}
		
		return;	
	}
	
	was_hit = false;

	alarm[alarm_index] = level.track[track_pos].steps;
}

text_spd = 2;
text_effect = 0;
question_text = "Do you want to try fishing?";
goodbye_text = "Alright,^ bye.";
options = ["Yes", "No"];

function initialize() {
	deac([oPlayer]);
	
	with (target_npc) {
		dir = round(point_direction(0, 0, -lengthdir_x(1, oPlayer.dir), -lengthdir_y(1, oPlayer.dir)));
	}
	
	//fade_out(fade_steps);
	t_box = scr_text(t_x1, t_y1, t_x2, t_y2, question_text, text_spd, text_effect, false, true);
	
	active = true;
}

RESULT_PERFECT = .95;
RESULT_GOOD = .8;
RESULT_OKAY = .5;

function process_result() {
	var pct = points / (level.track_len * Awards.perfect.amt);
	
	var arr;
	
	if (pct >= RESULT_PERFECT) {
		arr = DIFFICULTIES[difficulty].PRIZES[3];
		
		global.data.Progress.fish_count ++;
	} else if (pct >= RESULT_GOOD) {
		arr = DIFFICULTIES[difficulty].PRIZES[2];
		
		global.data.Progress.fish_count ++;
	} else if (pct >= RESULT_OKAY) {
		arr = DIFFICULTIES[difficulty].PRIZES[1];
	} else {
		arr = DIFFICULTIES[difficulty].PRIZES[0];
		
		global.data.Progress.fish_count --;
	}
	
	var total = 0;
	var len = array_length(arr);
	
	for (var i = 0; i < len; i ++) {
		total += arr[i].weight;
	}
	
	var prob = [];
	
	for (var i = 0; i < len; i ++) {
		array_push(prob, arr[i].weight / total);	
	}
	
	var r = scr_random_index(prob);
	
	return arr[r].item;
}

P_BAR_COLOR = c_yellow;
P_BAR_HEIGHT = 20;