// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

diag = noone;

player_speed = oPlayer.Speeds.Walk;

function initialize() {
	diag = scr_dialogue([["{gThere are too many tiny robotic ants on the floor for you to walk past.^ Go speak with {ySkipp{g about this.", 2, 0]], false)
	oPlayer.controllable = false;
	oPlayer.anim_state = oPlayer.AnimStates.IDLE;
	active = true;
}