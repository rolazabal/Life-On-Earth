States = {
	Normal: 0,
	Tip: 1,
};
state = States.Normal;
text = "";
hp_string = " Energy";
hp_string_width = string_width(hp_string);
hp_bar_width = sprite_get_width(sHpBar);
hp_display_width = hp_string_width + hp_bar_width * (global.data.Player.max_hp + 1);

hidden = false;

y1 = 0;
height = 20;
width = global.gWidth;
//clock_width = width / 2;

health_color = c_white;
health_warn = false;

opaque = false;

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

function effect_time_string(steps) {
	var seconds = ceil(steps / 60);
	var minutes = floor(seconds / 60);
	seconds = seconds % 60;
	return string(minutes) + ":" + (seconds < 10 ? "0" : "") + string(seconds);
}

function set_opaque(isOpaque) {
	opaque = isOpaque;
}