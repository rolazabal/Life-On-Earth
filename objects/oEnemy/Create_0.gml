States = {
	Idle: 0,
	Chase: 1,
	Cooldown: 2,
	KB: 3,
}
state = States.Idle;

dir = global.Directions.S;
spd = 2;

kb_dir = global.Directions.N;
kb_spd = spd;

detect_radius = 128;

t_x = 0;
t_y = 0;

cool_steps = 60;
kb_steps = 15;

bound = 64 * 8;
spawner = noone;

hp = 3;

function find_target() {
	if (instance_exists(oPlayer)) {
		t_x = oPlayer.x;
		t_y = oPlayer.y;
		return point_distance(x, y, t_x, t_y);
	}
	return detect_radius;
}

function apply_spd(_spd, _dir) {
	var w_spd = _spd;
	var n_x = x + lengthdir_x(w_spd, _dir);
	var inst = collision_rectangle(n_x, y, n_x + 32, y + 32, oCollisionBox, false, true);
	if (inst != noone && inst.object_index != oPlayer) {
		n_x = x;	
	}
	var n_y = y + lengthdir_y(w_spd, _dir);
	inst = collision_rectangle(x, n_y, x + 32, n_y + 32, oCollisionBox, false, true);
	if (inst != noone && inst.object_index != oPlayer) {
		n_y = y;	
	}
	x = n_x;
	y = n_y;
}

function knockback(_spd, _dir) {
	if (alarm[1] >= 0) {
		return;
	}
	scr_play_sfx(sfxHitMetal);
	kb_dir = _dir;
	kb_spd = _spd;
	hp --;
	alarm[1] = kb_steps;
	state = States.KB;
}

function despawn() {
	spawner.enemy = noone;
	instance_destroy();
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