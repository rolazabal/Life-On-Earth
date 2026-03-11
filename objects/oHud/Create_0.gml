States = {
	Normal: 0,
	Tip: 1,
};
state = States.Normal;
text = "";

hidden = false;

y1 = 0;
height = 20;
width = global.gWidth;
clock_width = width / 2;

demo_timer = 30;
timer_steps = 60;

function start_timer() {
	alarm[1] = timer_steps;
}

function hide() {
	hidden = true;	
}

function show() {
	hidden = false;
}

function display_tip(str) {
	text = str;
	state = States.Tip;
}

function display_hp() {
	text = "";
	state = States.Normal;
}

Animations = {
	Push: 0,
	Pull: 1,
};
animation_steps = 20;
animation = noone;

function push() {
	if (animation != noone) {
		return;
	}
	show();
	y1 = 0;
	animation = Animations.Push;
	alarm[0] = animation_steps;
}

function pull() {
	if (animation != noone) {
		return;
	}
	show();
	y1 = -height;
	animation = Animations.Pull;
	alarm[0] = animation_steps;
}

function isAnimating() {
	return animation != noone;	
}