HIT_SFX = sfxHitMetal;
MOVE_SPD = 2;
KB_SPD = 2;
MIN_YEILD = 0;
MAX_YIELD = 4;
YIELD_MAT = oMaterialMetal;
MAX_HP = 4;
WIDTH = 32;
HEIGHT = 32;
ORIG_X = 0;
ORIG_Y = 0;
SPR_WIDTH = 32;
SPR_HEIGHT = 32;
STATES = {
	IDLE: 0,
	KB: 1,
};
ALARMS = {
	ACTION: {index: 0, store: -1, steps: 30},
	KB: {index: 1, store: -1, steps: 15},
};

active = true;
dir = 0;
spd = 0;
hp = MAX_HP;
radio = noone;
state = STATES.IDLE;

function apply_spd(_spd) {
	var n_x = x + lengthdir_x(_spd, dir);
	var inst = collision_rectangle(n_x + ORIG_X, y + ORIG_Y, n_x + ORIG_X + WIDTH, y + ORIG_Y + HEIGHT, oCollisionBox, false, true);
	
	if (inst != noone && inst.object_index != oPlayer && !object_is_ancestor(inst.object_index, oMaterialParent)) {
		n_x = x;	
	}
	
	var n_y = y + lengthdir_y(_spd, dir);
	inst = collision_rectangle(x + ORIG_X, n_y + ORIG_Y, x + ORIG_X + WIDTH, n_y + ORIG_Y + HEIGHT, oCollisionBox, false, true);
	
	if (inst != noone && inst.object_index != oPlayer && !object_is_ancestor(inst.object_index, oMaterialParent)) {
		n_y = y;	
	}
	
	x = n_x;
	y = n_y;
}

function hit(points, dir) {
	scr_play_sfx(hit_sfx);
	
	hp = clamp(hp - points, 0, MAX_HP);
	
	if (hp < 1) {
		var r = round(random_range(MIN_YEILD, MAX_YIELD));
		
		repeat (r) {
			instance_create_layer(x, y, "Instances", YIELD_MAT);	
		}
		
		instance_destroy();
		
		return;
	}
	
	alarm[Alarms.KB.index] = Alarms.KB.steps;
	state = States.KB;
}

function activate () {
	active = true;
	
	scr_load_alarms();
}

function deactivate() {
	active = false;
	
	audio_stop_sound(radio);
	
	scr_store_alarms();
}