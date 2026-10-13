// Inherit the parent event
event_inherited();

TREASURE_INDEX = 1;
INSPIRATION_STR = "Straight to the point,^ eh?^ Wow,^ I am inspired by this!^ Hold on a minute.";

REPLACE = "*";

DIAG1 = [
	["{gYou show Dorian " + REPLACE + ".", 2, 0],
	["", 2, 0]
];

DIAG2 = [
	["I've made a new solar panel upgrade available!", 2, 0],
	["I've also updated my inventory of items.", 2, 0],
];

C_ALARM = 2;

DORIAN_SPD = 30;
DORIAN_DIST = 128;
WAIT_STEPS = 120;

INVENTION_SFX = sfxBuild;

dorian = noone;

diag = noone;

priority = PRIORITY.MEDIUM;

function initialize() {
	oPlayer.deactivate();
	
	DIAG1[0][0] = string_replace(DIAG1[0][0], REPLACE, global.Treasures[TREASURE_INDEX].name);
	DIAG1[1][0] = INSPIRATION_STR;

	diag = scr_dialogue(DIAG1, false);
	
	dorian = oCharMovement;
	
	active = true;
}