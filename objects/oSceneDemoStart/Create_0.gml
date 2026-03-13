// Inherit the parent event
event_inherited();

fade_steps = 60;

diag = noone;

function initialize() {
	fade_out(0);
	instance_create_layer(0, 0, "Instances", oPlayer);
	oGame.demo_started = true;
	oStructLocalizer.teleport();
	instance_deactivate_object(oEnemy);
	oPlayer.deactivate();
	global.Interface.Hud.hide();
	diag = scr_dialogue([["After much exploration,^ you have arrived at the ruins of legend.^ It is said that they contain a wonderful {ytreasure}.", 2, 0]], false);
	active = true;	
}