active = true;

// movement
dir = global.Directions.S;
subp = 16;
Speeds = {
	Creep: 1 * 16,
	Walk: 2 * 16,
	Run: 4 * 16
};
spd = Speeds.Walk;
x_spd = 0;
y_spd = 0;
x_subspd = 0;
y_subspd = 0;

// movement patterns
Patterns = {
	Lazy: {spd: Speeds.Creep, d_range: [32, 64], t_range: [2, 4]},
	Explorer: {spd: Speeds.Walk, d_range: [96, 455], t_range: [5, 8]},
	Coffee: {spd: Speeds.Run, d_range: [10, 16], t_range: [0.2, 2]},
	Still: {spd: Speeds.Creep, d_range: [2, 16], t_range: [4, 8]}
};
patt = Patterns.Coffee;

// distance counter
distance = 0;

function move_char(move_dir, move_spd, move_distance) {
	dir = move_dir;
	spd = move_spd;
	distance = move_distance;
}

path = [
	[global.Directions.E, 128],
	[global.Directions.SE, 45],
	[global.Directions.SW, 45],
	[global.Directions.W, 128],
	[global.Directions.NW, 45],
	[global.Directions.NE, 45],
];
path_i = 0;

function apply_spd(s, d) {
	x_tot = round(lengthdir_x(s, d)) + x_subspd;
	x_subspd = x_tot % subp;
	x_spd = (x_tot - x_subspd) / subp;
	nx = x + x_spd;
	inst = collision_rectangle(nx, y + 16, nx + 32, y + 32, oCollisionBox, false, true);
	if (inst != noone) {
		x_spd = 0;
		x_subspd = x_spd;
	}
	y_tot = round(lengthdir_y(s, d)) + y_subspd;
	y_subspd = y_tot % subp;
	y_spd = (y_tot - y_subspd) / subp;
	ny = y + y_spd;
	inst = collision_rectangle(x, ny + 16, x + 32, ny + 32, oCollisionBox, false, true);
	if (inst != noone) {
		y_spd = 0;
		y_subspd = y_spd;
	}
	x += x_spd;
	y += y_spd;
	return point_distance(0, 0, x_spd, y_spd);
}

function activate() {
	active = true;
}

function deactivate() {
	active = false;	
}