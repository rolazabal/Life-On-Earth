// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;
d_box = noone;

unwanted = [oPlayer, oEnemy, oFlame];

function initialize() {
	deac(unwanted);
	
	fade_out(fade_steps);
	
	active = true;
}