// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

fade_steps = 7;
menu = noone;

function initialize() {
	oPlayer.deactivate();
	//if (instance_exists(oEnemy)) {
		instance_deactivate_object(oEnemy);	
	//}
	active = true;
}