// Inherit the parent event
event_inherited();

diag = noone;

fade_steps = 60;

function initialize() {
	oPlayer.deactivate();
	global.Interface.Hud.push();
	fade_out(fade_steps);
	active = true;
}