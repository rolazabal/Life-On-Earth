// Inherit the parent event
event_inherited();

priority = PRIORITY.LOW;

fade_steps = 60;

C_ALARM = 2;
WAIT_STEPS = 15 * 60;

splash = 0;

function initialize() {
	// screen black
	fade_out(0);
	
	splash = new_overlay(sGuide, 1, 0, 0, 1, 0);
	
	alarm[C_ALARM] = fade_steps;
	
	active = true;
}