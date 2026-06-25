// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

function initialize() {
	
	oPlayer.deactivate();
	
	d_box = scr_dialogue([["Did someone drop this?^ You found a lost item.", 2, 0]], false);
	
	active = true;
}