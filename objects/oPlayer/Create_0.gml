// state
active = true;
control = true;

// movement directions
Directions = {
	E: point_direction(0, 0, 1, 0),
	NE: point_direction(0, 0, 1, -1),
	N: point_direction(0, 0, 0, -1),
	NW: point_direction(0, 0, -1, -1),
	W: point_direction(0, 0, -1, 0),
	SW: point_direction(0, 0, -1, 1),
	S: point_direction(0, 0, 0, 1),
	SE: point_direction(0, 0, 1, 1)
};
dir = Directions.S;

// movement speeds
subp = 16;
Speeds = {
	Creep: 1 * subp,
	Walk: 2.5 * subp,
	Run: 4 * subp
};
spd = Speeds.Walk;
x_spd = 0;
y_spd = 0;
x_subspd = 0
y_subspd = 0;

// b_box
b_x1 = 8;
b_y1 = 16;
b_x2 = 23;
b_y2 = 29;

function apply_spd(s, d) {
	x_tot = round(lengthdir_x(s, d)) + x_subspd;
	x_subspd = x_tot % subp;
	x_spd = (x_tot - x_subspd) / subp;
	nx = x + x_spd;
	_list = ds_list_create();
	_num = collision_rectangle_list(nx + b_x1, y + b_y1, nx + b_x2, y + b_y2, oCollisionBox, false, true, _list, false);
	if (_num > 0) {
		for (i = 0; i < _num; i++) {
			inst = _list[| i];
			switch(inst.object_index) {
				case oWarp:
					inst.warp();
					break;
				default:
					while(inst != noone && x_spd != 0) {
						x_subspd = 0;
						x_spd = x_spd - sign(x_spd);
						nx = x + x_spd;
						// this could cause problems
						inst = collision_rectangle(nx + b_x1, y + b_y1, nx + b_x2, y + b_y2, oCollisionBox, false, true);	
					}
					break;
			}
		}
	}
	ds_list_destroy(_list);
	
	y_tot = round(lengthdir_y(s, d)) + y_subspd;
	y_subspd = y_tot % subp;
	y_spd = (y_tot - y_subspd) / subp;
	ny = y + y_spd;
	_list = ds_list_create();
	_num = collision_rectangle_list(x + b_x1, ny + b_y1, x + b_x2, ny + b_y2, oCollisionBox, false, true, _list, false);
	if (_num > 0) {
		for (i = 0; i < _num; i++) {
			inst = _list[| i];
			switch(inst.object_index) {
				case oWarp:
					inst.warp();
					break;
				default:
					while (inst != noone && y_spd != 0) {
						y_subspd = 0;
						y_spd = y_spd - sign(y_spd);
						ny = y + y_spd;
						inst = collision_rectangle(x + b_x1, ny + b_y1, x + b_x2, ny + b_y2, oCollisionBox, false, true);
					}
					break;
			}
		}
	}
	ds_list_destroy(_list);
	
	x += x_spd;
	y += y_spd;
	return point_distance(0, 0, x_spd, y_spd);
}

function deactivate() {
	active = false;	
}

function activate() {
	active = true;	
}

attack_steps = 15;
img = 0;

kb_dir = Directions.S;
kb_spd = 0;
kb_steps = 10;

function knockback(spd, _dir) {
		kb_dir = _dir;
		kb_spd = spd;
		alarm[1] = kb_steps;
		global.data.Player.hp --;
		control = false; // re-write there to be control and ACTIVE which is heirarchical
}