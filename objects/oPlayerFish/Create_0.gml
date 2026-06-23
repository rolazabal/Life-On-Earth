Animations = {
	cast: {
		start: 0,
		_end: 3,
		steps: 60,
		loop: false,
		sfx: noone,
	},
	reel: {
		start: 8,
		_end: 10,
		steps: 50,
		loop: false,
		sfx: noone,
	},
	idle1: {
		start: 3,
		_end: 4,
		steps: 40,
		loop: true,
		sfx: noone,
	},
	idle2: {
		start: 6,
		_end: 7,
		steps: 20,
		loop: true,
		sfx: noone,
	},
	yank: {
		start: 5,
		_end: 7,
		steps: 15,
		loop: false,
		sfx: sfxSwing,
	}
};
animation = Animations.idle1;

complete = false;

function do_anim(type) {
	animation = type;
	alarm[0] = type.steps;
	complete = false;
	image_index = type.start;
	
	if (type.sfx == noone) {
		exit;	
	}
	
	scr_play_sfx(type.sfx);
}

image_speed = 0;