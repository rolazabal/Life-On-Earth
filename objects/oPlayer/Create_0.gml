// state
active = false;
controllable = true;

// movement directions
dir = global.Directions.S;

// subpixels
subp = 16;
x_subspd = 0
y_subspd = 0;

// movement speeds
Speeds = {
	Walk: 2 * subp,
	Run: 3 * subp
};
spd = Speeds.Walk;
x_spd = 0;
y_spd = 0;

// b_box
b_x1 = 8;
b_y1 = 16;
b_x2 = 23;
b_y2 = 29;

is_hot = false;

SPECIAL_SPEED_BOOST = 1.2;

function handle_collision(_num, _list, isHorizontal) {
	if (_num < 1) {
		return;	
	}
	for (var i = 0; i < _num; i++) {
		var inst = _list[| i];
		switch(inst.object_index) {
			case oDoor:
			case oWarp:
				inst.warp();
				break;
			case oMaterialMetal:
			case oMaterialRock:
			case oMaterialPlastic:
				collect_material(inst);
				break;
			default:
				while(inst != noone && (isHorizontal ? x_spd != 0 : y_spd != 0)) {
					if (isHorizontal) {
						x_subspd = 0;
						x_spd = x_spd - sign(x_spd);
						nx = x + x_spd;
						inst = collision_rectangle(nx + b_x1, y + b_y1, nx + b_x2, y + b_y2, oCollisionBox, false, true);
					} else {
						y_subspd = 0;
						y_spd = y_spd - sign(y_spd);
						ny = y + y_spd;
						inst = collision_rectangle(x + b_x1, ny + b_y1, x + b_x2, ny + b_y2, oCollisionBox, false, true);
					}
				}
				break;
		}
	}
}

function apply_spd(_spd, _dir) {
	// horizontal
	var x_tot = round(lengthdir_x(_spd, _dir)) + x_subspd; // total subpixel speed
	x_subspd = x_tot % subp; // subpixel component of speed
	x_spd = (x_tot - x_subspd) / subp;
	var nx = x + x_spd;
	var _list = ds_list_create();
	var _num = collision_rectangle_list(nx + b_x1, y + b_y1, nx + b_x2, y + b_y2, oCollisionBox, false, true, _list, false);
	handle_collision(_num, _list, true);
	ds_list_destroy(_list);
	// vertical
	var y_tot = round(lengthdir_y(_spd, _dir)) + y_subspd;
	y_subspd = y_tot % subp;
	y_spd = (y_tot - y_subspd) / subp;
	var ny = y + y_spd;
	_list = ds_list_create();
	_num = collision_rectangle_list(x + b_x1, ny + b_y1, x + b_x2, ny + b_y2, oCollisionBox, false, true, _list, false);
	handle_collision(_num, _list, false);
	ds_list_destroy(_list);
	// apply speed, return distance traveled
	x += x_spd;
	y += y_spd;
	return point_distance(0, 0, x_spd, y_spd);
}

function deactivate() {
	//anim_state = AnimStates.IDLE;
	active = false;	
	
	if (room != rDesert) {
		return;
	}
	
	clock_update();
	// store heat damage timer only when in desert
	if (is_hot) {
		// make sure not to store -1
		Alarms.Heat.store = clamp(alarm[Alarms.Heat.index], 0, Alarms.Heat.steps);
	}
}

function activate() {
	active = true;
	
	if (room != rDesert) {
		return;
	}
	
	clock_update();
	// load stored value if in desert, reset stored value otherwise
	if (is_hot) {
		alarm[Alarms.Heat.index] = Alarms.Heat.store;
		return;
	}
	Alarms.Heat.store = Alarms.Heat.steps;
}

img = 0;

kb_dir = global.Directions.S;
kb_spd = 0;

Alarms = {
	Attack1: {index: 0, steps: 15},
	Attack2: {index: 1, steps: 26},
	Cooldown: {index: 2, steps: 10},
	Knockback: {index: 3, steps: 10},
	Heat: {index: 4, steps: 3600, store: 3600 * (1 + (global.active_effect == global.Effects.HeatResist))},
	Hurt: {index: 5, steps: 15}
}

function knockback(_spd, _dir) {
	if (alarm[Alarms.Hurt.index] > 0 || alarm[Alarms.Attack2.index] > 0 || global.data.Player.hp < 1) {
		exit;	
	}
	kb_dir = _dir;
	kb_spd = _spd * subp;
	alarm[Alarms.Knockback.index] = Alarms.Knockback.steps;
	alarm[Alarms.Hurt.index] = Alarms.Hurt.steps;	// yhis is for the red effect
	controllable = false;
	anim_state = AnimStates.HURT;
	scr_play_sfx(sfxHurt);
	global.Interface.Game.hurt_player(1);
}

// animation states
AnimStates = {
	IDLE: 0,
	WALK: 1,
	ATTACK1: 2,
	ATTACK2: 3,
	HURT: 4
}
anim_state = AnimStates.IDLE;

// attack hitbox
Hit = {
	width: 14,
	height: 14,
	x_off: 0,
	y_off: 0,
};

// special attack hitbox
S_Hit = [
	{
		width: 32, //s
		height: 16,
		x_off: 8,
		y_off: 24,
	},
	{
		width: 16, //w
		height: 32,
		x_off: -8,
		y_off: 8,
	},
	{
		width: 32, //n
		height: 16,
		x_off: -8,
		y_off: -8,
	},
	{
		width: 16, //e
		height: 32,
		x_off: 24,
		y_off: -8,
	}
];

function do_normal_attack() {
	scr_play_sfx(sfxSwing);
	alarm[Alarms.Attack1.index] = Alarms.Attack1.steps;
	controllable = false;
	anim_state = AnimStates.ATTACK1;
	sprite_index = sPlayerAttack;
	image_speed = 2 / Alarms.Attack1.steps;
	Hit.width = 16;
	Hit.height = 16;
	switch(dir) {
		case global.Directions.NE:
		case global.Directions.SE:
		case global.Directions.E:
			image_index = 4;
			Hit.x_off = 20;
			Hit.y_off = 12;
			break;
		case global.Directions.N:
			image_index = 10;
			Hit.x_off = 8;
			Hit.y_off = -4;
			break;
		case global.Directions.NW:
		case global.Directions.SW:
		case global.Directions.W:
			image_index = 7;
			Hit.x_off = -4;
			Hit.y_off = 16;
			break;
		case global.Directions.S:
			image_index = 1;
			Hit.x_off = 8;
			Hit.y_off = 20;
			break;
	}
}

function do_special_attack() {
	scr_play_sfx(sfxHitRock);
	alarm[Alarms.Attack2.index] = Alarms.Attack2.steps;
	//controllable = false;
	anim_state = AnimStates.ATTACK2;
	sprite_index = sPlayerSpecial;
	image_speed = 5 / Alarms.Attack2.steps;
	switch(dir) {
		case global.Directions.NE:
		case global.Directions.SE:
		case global.Directions.E:
			image_index = 3;
			break;
		case global.Directions.N:
			image_index = 2;
			break;
		case global.Directions.NW:
		case global.Directions.SW:
		case global.Directions.W:
			image_index = 1;
			break;
		case global.Directions.S:
			image_index = 0;
			break;
	}
}

function process_hits(hit_box) {
	var _list = ds_list_create();
	var _x = x + hit_box.x_off;
	var _y = y + hit_box.y_off;
	var _num = collision_rectangle_list(_x, _y, _x + hit_box.width, _y + hit_box.height, oHittable, false, true, _list, false);
	for (var i = 0; i < _num; i ++) {
		var inst = _list[| i];
		switch(inst.object_index) {
			case oResource:
				inst.hit(1 + (global.active_effect == global.Effects.Buff || global.active_effect == global.Effects.BuffMagnet));
				break;
			case oSentry:
			case oDrill:
			case oFlame:
				if (global.active_effect == global.Effects.Buff || global.active_effect == global.Effects.BuffMagnet) {
					inst.knockback(2, 8, dir);
				} else {
					inst.knockback(1, 5, dir);
				}
				break;
			case oMaterialMetal:
			case oMaterialRock:
			case oMaterialPlastic:
				collect_material(inst);
				break;
		}
	}
	ds_list_destroy(_list);
}

function clock_update() {
	var mins = global.clock_vars.minutes;
	is_hot = global.active_effect != global.Effects.HeatResist && (mins >= 8 * 60 && mins <= 20 * 60);
}

global.Interface.Clock.add_listener(object_index);

clock_update();

material_collected = false;

function collect_material(inst) {
	material_collected = inst.collect();
}