event_inherited();

active = true;

var r = random_range(0, 1);
clockwise = global.DEMO || (r < 0.5);

ANIM_FRAMES = 4;

States = {
	normal: 0,
	kb: 1,
};
state = States.normal;
silent = true;

rows = [
	{
		dir: 0,
		n_flames: 0,
		active: true
	},
	{
		dir: 90,
		n_flames: 0,
		active: true
	},
	{
		dir: 180,
		n_flames: 0,
		active: true
	},
	{
		dir: 270,
		n_flames: 0,
		active: true
	}, 
];
row_len = array_length(rows);

max_hp = 3;
hp = max_hp;
max_yield = 16;
min_yield = 8;
yield_mat = oMaterialMetal;
radius = 64;
flame_len = 3;
spin_spd = .75;
radio = noone;
dir = global.Directions.S;
spd = 2;

Alarms = {
	normal: {index: 0, store: -1, steps: 15},
	kb: {index: 1, store: -1, steps: 30}
};

function activate() {
	active = true;
	
	scr_load_alarms();
}

function deactivate() {
	active = false;
	
	audio_stop_sound(radio);
	
	scr_store_alarms();
}

function knockback(points, _spd, _dir) {
	if (state == States.kb) {
		return;
	}
	
	scr_play_sfx(sfxHitMetal);
	
	hp = clamp(hp - points, 0, max_hp);

	if (hp < 1) {
		var yeild = round(random_range(min_yield, max_yield));
	
		repeat (yeild) {
			instance_create_layer(x, y, "Instances", yield_mat);	
		}
	
		instance_destroy();
		
		return;
	}
	
	silent = true;
	
	for (var i = 0; i < row_len; i ++) {
		var cur = rows[i];
		
		cur.n_flames = 0;
	}
	
	spd = _spd;
	dir = _dir;
	
	state = States.kb;
	alarm[Alarms.kb.index] = Alarms.kb.steps;
}

b_x = 0;
b_y = 0;
width = 32;
height = 32;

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