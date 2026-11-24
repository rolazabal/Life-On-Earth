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

target_steps = 5; // time to move toward target
attack_steps = 60;

move_adv = .1; // lerp advance

target_x = -1;
target_y = -1;

dir = 0;

max_hp = 4;
hp = max_hp;

Alarms = {
	Action: {index: 0, steps: target_steps, store: -1},
	Attack: {index: 1, steps: attack_steps, store: -1},
};

spr_normal = sDrill;
spr_attack = sDrillAttack;

attack_img = 0;

sprite_index = spr_normal;

LOOT_RANGE = [8, 12];

function knockback(points, _spd, _dir) {
	if (state != States.Attack || was_hit) {
		return;	
	}
	
	show_debug_message("drill was hit!");
	
	scr_play_sfx(sfxHitMetal);
	
	hp = clamp(hp - points, 0, max_hp);

	if (hp < 1) {
		var yeild = round(random_range(LOOT_RANGE[0], LOOT_RANGE[1]));
	
		repeat (yeild) {
			//var r = random_range(0, 1);
			//instance_create_layer(x, y, "Instances", (r > .5) ? oMaterialMetal : oMaterialRock);
			instance_create_layer(x, y, "Instances", oMaterialMetal);
		}
	
		instance_destroy();
		
		return;
	}
	
	if (alarm[Alarms.Attack] > 7) {
		alarm[Alarms.Attack] = 7;
	}

	was_hit = true;
}

function activate () {
	active = true;
	
	scr_load_alarms();
}

function deactivate() {
	active = false;
	
	scr_store_alarms();
}

was_hit = false;

function do_attack() {
	was_hit = false;
	
	scr_play_sfx(sfxSwing);
	
	sprite_index = spr_attack;
	attack_img = 0;
	alarm[Alarms.Action.index] = attack_steps;
	state = States.Attack;
}

spr_width = sprite_get_width(sDrill);
spr_height = sprite_get_height(sDrill);