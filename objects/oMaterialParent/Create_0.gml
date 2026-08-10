active = true;

despawn_steps = 600;
flicker_steps = 4;
alpha = 1;

// deviation
dev = 64;

// pick resting point
target_x = x + round(random_range(-dev, dev));
target_y = y + round(random_range(-dev, dev));

spr_width = sprite_get_width(sprite_width);
spr_height = sprite_get_height(sprite_index);

while (collision_rectangle(target_x, target_y, target_x + 16, target_y + 16, oCollisionBox, false, true) != noone) {
	target_x = x + round(random_range(-dev, dev));
	target_y = y + round(random_range(-dev, dev));
}

// advancement
dir = point_direction(x, y, target_x, target_y);
adv = 2;

// gravity and vertical speed
grav = 2;
var med = point_distance(x, y, target_x, target_y) / 2;
var steps = med / adv;
v_spd = steps * grav; // v_spd will cancel out at med point
v_y = v_spd;
v_fac = .5;

onFloor = false;

attract_speed = .2;

hit_ground_sfx = sfxCursor;

resource_str = "metal";

Alarms = {
	Despawn: {index: 0, steps: 600, store: -1},
	Anim: {index: 1, steps: 4, store: -1}
};

function collect() {
	if (!onFloor) {
		return false;	
	}
	
	global.data.Resources[$ resource_str] ++;
	
	instance_destroy();
	
	return true;
}

function deactivate() {
	active = false;
	
	Alarms.Anim.store = alarm[Alarms.Anim.index];
	Alarms.Despawn.store = alarm[Alarms.Despawn.index];
}

function activate() {
	active = true;
	
	alarm[Alarms.Anim.index] = Alarms.Anim.store;
	alarm[Alarms.Despawn.index] = Alarms.Despawn.store;
}

function do_flicker() {
	image_alpha = !image_alpha;
	alarm[Alarms.Anim.index] = Alarms.Anim.steps;
}