active = true;

radius = 128;
attack_radius = 64;

States = {
	Target: 0,
	Travel: 1,
	Attack: 2,
	KB: 3,
};
state = States.Target;

target_steps = 80; // time to move toward target
attack_steps = 60;

move_adv = .1; // lerp advance

target_x = -1;
target_y = -1;

max_hp = 2;
hp = max_hp;

Alarms = {
	Action: {index: 0, steps: 0, store: -1},
	Knockback: {index: 1, steps: 0, store: -1}
};

spr_normal = sDrill;
spr_attack = sDrillAttack;

sprite_index = sDrill;

function knockback(points, _spd, _dir) {
	if (alarm[Alarms.Knockback.index] > -1) {
		return;
	}
	
	scr_play_sfx(sfxHitMetal);
	
	hp = clamp(hp - points, 0, max_hp);
	
	alarm[Alarms.Knockback.index] = Alarms.Knockback.steps;
	
	state = States.KB;
}

function draw_hp_bar(_x, _y, width, height) {
	if (hp >= max_hp) {
		return;
	}

	draw_set_color(c_black);
	draw_rectangle(_x, _y, _x + width, _y + height, false);
	
	var x_off = (hp / max_hp) * width;
	
	draw_set_color(c_red);
	draw_rectangle(_x, _y, _x + x_off, _y + height, false);
}

function activate () {
	active = true;
	
	alarm[Alarms.Action.index] = Alarms.Action.store;
	alarm[Alarms.Knockback.index] = Alarms.Knockback.store;
}

function deactivate() {
	active = false;
	
	Alarms.Action.store = alarm[Alarms.Action.index];
	Alarms.Knockback.store = alarm[Alarms.Knockback.index];
}

function do_attack() {
	// check if under plate
	if (false) {
		return;	
	}
	
	scr_play_sfx(sfxSwing);
	
	sprite_index = spr_attack;
	alarm[Alarms.Action.index] = attack_steps;
	state = States.Attack;
}