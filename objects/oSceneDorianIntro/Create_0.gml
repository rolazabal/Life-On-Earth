// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 30;

DORIAN_X = 320;
DORIAN_Y = 528 + 32;
PLAYER_X = 512;
PLAYER_Y = 640;

dorian = noone;

diag = noone;

DORIAN_SPD = 24;
PLAYER_SPD = 24;

WAIT_STEPS = 80;
C_ALARM = 2;

FIX_SFX = sfxBuild;

DIAG1 = [
	["...^ Looks like I need more materials.", 2, 0],
];

DIAG2 = [
	["H-Hello!", 2, 2],
];

DIAG3 = [
	["You must be the new robot in town.^ Skipp told me about you,^ how's your recovery going?", 2, 0],
	["...^ Wow,^ that's a fascinating discovery!", 2, 2],
	["I am glad to hear that you're doing better now!^ My name is {yDorian},^ I am an inventor.", 2 ,0],
	["I recon that your skills could be a great help to me doing maintenance on our solar panels.", 2, 0],
	["See,^ they wear out over time and need parts repaired but it has been hard for us to keep up with the material cost.", 2, 0],
	["If you are able to venture outside and come back fine,^ surely you could to harvest some materials while you're out there", 2, 0],
	["I'm sure you've seen the piles of plastic, metal, and rock debris scattered throughout.^ Hit 'em and bring those materials back to my workshop when you can!", 2, 0],
	["I could even turn those materials into useful items for you.^ I'll be waiting!", 2, 2],
];

function initialize() {
	global.data.Progress.dorian_intro = false;
	
	oPlayer.deactivate();
	
	global.Interface.Hud.push();
	
	fade_out(fade_steps);
	
	active = true;
}