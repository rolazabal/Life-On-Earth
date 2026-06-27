// Inherit the parent event
event_inherited();

priority = PRIORITY.LOW;

fade_steps = 7;
menu = noone;

unwanted = [oSentry, oMaterialMetal, oMaterialPlastic, oMaterialRock, oFlame];

function initialize() {
	oPlayer.deactivate();
	
	deac(unwanted);
	
	fade_out(fade_steps);
	
	active = true;
}