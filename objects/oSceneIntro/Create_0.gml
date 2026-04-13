// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;

diag = noone;

function initialize() {
	room_goto_next();
	end_cutscene();
	return;
	fade_out(0);
	instance_create_layer(0, 0, "Instances", oPlayer);
	oGame.demo_started = true;
	oStructLocalizer.teleport();
	instance_deactivate_object(oEnemy);
	oPlayer.deactivate();
	global.Interface.Hud.hide();
	diag = scr_dialogue([["After much exploration in the desert,^ you have arrived at an ancient ruin said to contain the {ywonderful treasure}.", 2, 0]], false);
	active = true;	
}