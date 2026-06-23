event_inherited();

priority = PRIORITY.LOW;

fade_steps = 120;

function initialize() {
	oPlayer.deactivate();
	global.Interface.Hud.push();
	fade_out(fade_steps);
	
	// save the game
	scr_save_game();
	
	active = true;
}