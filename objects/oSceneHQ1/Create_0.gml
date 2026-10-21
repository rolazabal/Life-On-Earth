// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

diag = noone;

DIAG1 = [
	["So,^ you've regained consciousness,^ correct?", 2, 0],
	["I found you just outside this cluster a few moments ago...^ My name's {ySkipp}.", 2, 0],
	["You must've been headed somewhere before things went south.^ May I ask what happened?", 2, 0],
];

DIAG2 = [
	["...^ I see...^ You cannot recall your own name or where you were headed.", 2, 0],
	["Are you still low on {yenergy}?^ It seems you are not supported by my charging station.", 2, 0],
];

DIAG3 = [
	["That's no good,^ that's the only kind we have in our cluster.", 2, 0],
];

DIAG4 = [
	["Now that I think of it,^ you don't look like any other robot I've ever seen.", 2, 0],
	["...^ Ah,^ maybe this'll work.^ Here,^ try using this.", 2, 0],
];

DIAG5 = [
	["{gSkipp tossed you a {ymega battery{g.^ You can use it from the {yItems{g screen in the menu.", 2, 0],
];

skipp = noone;

player = oPlayer;

PLAYER_Y = 272;
PLAYER_SPD = 32;
SKIPP_SPD = 32;
SKIPP_X = 256;
SKIPP_Y = 320;

PAUSE_STEPS = 30;

C_ALARM = 2;

function initialize() {
	global.Interface.Game.inventory_add_item(global.Items.mega_batteries, 3);

	player.deactivate();
	
	player.anim_state = player.AnimStates.WALK;
	
	player.dir = global.Directions.S;

	active = true;
}