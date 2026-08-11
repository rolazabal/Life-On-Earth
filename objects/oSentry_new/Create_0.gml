event_inherited();

STATES = {
	IDLE: 0,
	CHASE: 1,
	COOLDOWN: 2,
	KB: 3,
	FADE: 4,
};
ALARMS = {
	COOLDOWN: {index: 0, steps: 60, store: -1},
	KB: {index: 1, steps: 15, store: -1},
	DESPAWN: {index: 2, steps: 30, store: -1}
};
DETECT_RADIUS = 128;
SPAWN_RADIUS = 64 * 8;
MAX_HP = 3;
ORIG_X = 8;
ORIG_Y = 12;
WIDTH = 15;
HEIGHT = 20;

state = STATES.IDLE;
spawner = noone;
hp = MAX_HP;

/*
States = {
	Idle: 0,
	Chase: 1,
	Cooldown: 2,
	KB: 3,
	Fade: 4,
}
state = States.Idle;

dir = global.Directions.S;
spd = 2;

kb_dir = global.Directions.N;
kb_spd = spd;

detect_radius = 128;

t_x = 0;
t_y = 0;

bound = 64 * 8;
spawner = noone;

max_hp = 3;
hp = max_hp;

angle = 0;
angle_icr = .5;

image_speed = 0;
idle_img = 4;
kb_img = 1;
chase_img_no = 4;

b_x = 8;
b_y = 12;
width = 15;
height = 20;

spr_width = sprite_get_width(sprite_index);
spr_height = sprite_get_height(sprite_index);
spr_y_origin = sprite_get_yoffset(sprite_index);

hp_bar_width = spr_width;
hp_bar_height = 2;

active = true;

cool_steps = 60;
kb_steps = 15;
fade_steps = 30;

Alarms = {
	Cooldown: {index: 0, steps: 60, store: -1},
	Knockback: {index: 1, steps: 15, store: -1},
	Despawn: {index: 2, steps: 30, store: -1}
};

radio = noone;

player_kb_spd = 5;

function find_target() {
	if (instance_exists(oPlayer) && global.active_effect != global.Effects.Invisible) {
		t_x = oPlayer.x;
		t_y = oPlayer.y;
		return point_distance(x, y, t_x, t_y);
	}
	return detect_radius;
}

function apply_spd(_spd, _dir) {
	var w_spd = _spd;
	var n_x = x + lengthdir_x(w_spd, _dir);
	var inst = collision_rectangle(n_x + b_x, y + b_y, n_x + b_x + width, y + b_y + height, oCollisionBox, false, true);
	if (inst != noone && inst.object_index != oPlayer && !object_is_ancestor(inst.object_index, oMaterialParent)) {
		n_x = x;	
	}
	var n_y = y + lengthdir_y(w_spd, _dir);
	inst = collision_rectangle(x + b_x, n_y + b_y, x + b_x + width, n_y + b_y + height, oCollisionBox, false, true);
	if (inst != noone && inst.object_index != oPlayer && !object_is_ancestor(inst.object_index, oMaterialParent)) {
		n_y = y;	
	}
	x = n_x;
	y = n_y;
}

function knockback(points, _spd, _dir) {
	if (alarm[Alarms.Knockback.index] > -1) {
		return;
	}
	
	audio_stop_sound(radio);
	
	scr_play_sfx(sfxHitMetal);
	
	kb_dir = _dir;
	kb_spd = _spd * 1.5;
	
	hp = clamp(hp - points, 0, max_hp);
	
	alarm[Alarms.Knockback.index] = Alarms.Knockback.steps;
	
	state = States.KB;
}

function despawn() {
	spawner.enemy = noone;
	alarm[Alarms.Despawn.index] = Alarms.Despawn.steps;	
	state = States.Fade;
}

function defeat() {
	spawner.deactivate();
	
	scr_play_sfx(sfxHitMetal);
	
	var yeild = round(random_range(1, 3));
	
	repeat (yeild) {
		instance_create_layer(x, y, "Instances", oMaterialMetal);	
	}
	
	instance_destroy();
}

function activate() {
	active = true;
	
	scr_load_alarms();
}

function deactivate() {
	active = false;
	
	audio_stop_sound(radio);
	
	scr_store_alarms();
}

function draw_shadow() {
	draw_sprite_ext(sShadow, 0, x + spr_width / 2, y + spr_height - spr_y_origin, 1, 1, 0, c_white, 0.25);	
}