States = {
	Active: 0,
	Frozen: 1,
	Dissapearing: 2,
	Appearing: 3,
};
state = States.Active;

index = -1;
bot = noone;

// dialogue
text_spd = 2;
text = [
	"Hi, my name is ",
	"Hi, my name is ",
	"Hi, my name is ",
	"Welcome to the {ycluster} ^--that's what we call this town!!!!^ We are supposed to be robots.",
	"Our lives depend on the electricity stored in the {ybattery},^ which is located in the center of the cluster.",
	"Unique dialogue!!!!!!!!!!!!!!!!!!!!!",
	"Hahaha^^^^^\thahahaAhahah((((^^^^.",
	"I can't.^ It's just too much.^ For starters,^ [[[[ [[[[ [[.^ [[[[ [[[ [[[ [[[[[[,^ [[[ [[[[[.^ [[[[[[[!^ Right?!",
	"You can gather materials in the {rdesert} East of the cluster.^ But be careful,^ for it is dangerous.",
	"I like your {bgreen} hair.",
	"You can {yskip} dialogue with a press of the {yB button}...^ But thats no FUN.",
	"You are also a robot,^ but a strange one that is unlike us...",
	"YEAAAAAAAAAAAAAAAAAAAAAAAAH!^ yeah.",
	"The {gworkshop} is the {rgreen} building.^ There,^ you can trade the materials for items and manage our {ysolar farm}.",
	"Hey...^^ Press the {ystart button}...^^ You WON'T regret it...^^",
	"who are you?",
	"{yRunning shoes}.^ The only ^{yshoes} that run when you...^ That you {yrunning} when the.^ {yWait}.^ When you hold down the ^{yB button}?",
	"{yRunning shoes}.^ The only ^{yshoes} that run when you...^ That you {yrunning} when the.^ Wait.^ When you hold down the ^{yB button}?",
	"{yRunning shoes}.^ The only ^{yshoes that} run when you...^ That you {yrunning} when the.^ Wait.^ When you hold down the ^{yB button}?",
	"You REALLY shouldn't bother people like this.",
	"You REALLY shouldn't bother people like this.",
	"Nice to meet you!",
	"You see that number in the top left corner?^ Oh you do?^ I was just pulling your leg.",
	"As time passes, our {ysolar panels} degrade and eventually need maintenance.",
	"Are you prepared for the next storm????^ [That's a mechanic I want to implement,^ just go along with it.]",
	"I've heard many stories of great treasures found in the desert.^ I find them hard to believe.",
	"I can't believe it's not placeholder!",
	"I paused my GAME to be here! ^...wait",
	"I think that like the world ended like 1000 years ago or something",
	"I wish this game had a fishing minigame harder than anything else else in it. ^That would be awesome.",
	"So,^ apparently you're supposed to just find all the treasures and ^NOT eat them. ^Wish I had known that one.",
	"Tired of us yet?",
	"who am i"
];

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
var list = struct_get_names(Patterns);
patt = Patterns[$ list[round(random_range(0, array_length(list) - 1))]];

// distance counter
distance = 0;

function move_char(move_dir, move_spd, move_distance) {
	if (state != States.Active) {
		return;	
	}
	dir = move_dir;
	spd = move_spd;
	distance = move_distance;
}

alarm[0] = round(random_range(patt.t_range[0] * 60, patt.t_range[1] * 60));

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

fade_steps = 30;

function disappear() {
	state = States.Dissapearing;
	alarm[1] = fade_steps;
}

function appear(_type) {
	bot = _type;
	find_place();
	state = States.Appearing;
	alarm[1] = fade_steps;
}

function talk() {
	if (state != States.Active) {
		exit;	
	}
	var t_len = array_length(text);
	var r_i = round(random_range(0, t_len - 1));
	var dialogue = [[text[r_i], text_spd, round(random_range(0, 2))]];
	if (r_i < 3) {
		dialogue[0][0] += bot.name + ".";
	}
	scene_dialogue(dialogue, self);
}

function activate() {
	state = States.Active;	
}

function deactivate() {
	state = States.Frozen;
}

function find_place() {
	x = round(random_range(64, room_width - 64 * 2));
	y = round(random_range(64, room_height - 64* 2));
	while (collision_rectangle(x, y, x + 32, y + 32, oCollisionBox, false, true) != noone) {
		x = round(random_range(64, room_width - 64 * 2));
		y = round(random_range(64, room_height - 64* 2));
	}
}