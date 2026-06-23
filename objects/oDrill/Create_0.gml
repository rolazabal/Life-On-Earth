active = true;

radius = 128;
attack_radius = 64;

States = {
	target: 0,
	travel: 1,
	attack: 2,
	knock: 3,
};
state = States.target;

target_steps = 80; // time to move toward target

move_adv = .1; // lerp advance

target_x = -1;
target_y = -1;