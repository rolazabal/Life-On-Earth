// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;
d_box = noone;

function initialize() {
	oPlayer.deactivate();
	
	fade_out(fade_steps);
	//global.Interface.Hud.push();
	
	active = true;
}