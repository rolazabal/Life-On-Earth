radius = 80;

o_x = x + 16;
o_y = y + 16;

flame_len = 4;

rows = [
	{
		dir: 0,
		n_flames: 0
	},
	{
		dir: 90,
		n_flames: 0
	},
	{
		dir: 180,
		n_flames: 0
	},
	{
		dir: 270,
		n_flames: 0
	}, 
];

active = true;
spin = true;

flame_delay = 12;

function row_alarm(index) {
	rows[index].n_flames += (active) ? 1 : -1;

	if (rows[index].n_flames > 0 && rows[index].n_flames < flame_len) {
		alarm[index] = flame_delay;
	}
}

cycle_steps = 200;

img = 0;

flame_anim_steps = 5;

alarm[5] = flame_anim_steps;

radio = noone;

function config(cycle) {
	cycle_steps = cycle;
	alarm[4] = cycle_steps;
}

alarm[4] = cycle_steps;

clockwise = true;

image_speed = 0;

hp = 5;

function knockback(points, _spd, _dir) {
	hp -= points;
	if (hp < 1) {
		instance_destroy();	
	}
}

function deactivate() {
	alarm[4] = 0;
	active = false;
	spin = false;
}

function activate() {
	active = true;
	spin = true;
	alarm[4] = cycle_steps;
}