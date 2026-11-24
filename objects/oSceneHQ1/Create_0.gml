// Inherit the parent event
event_inherited();

FILE_DIAG = "SCENE_HQ1";

priority = PRIORITY.HIGH;

diag = noone;

skipp = noone;

player = oPlayer;

PLAYER_Y = 272;
PLAYER_SPD = 32;
SKIPP_SPD = 32;
SKIPP_X = 256;
SKIPP_Y = 320;

PAUSE_STEPS = 30;

C_ALARM = 2;

function initialize() {
	global.Interface.Dialogue.load_diag(FILE_DIAG);
	
	global.Interface.Game.inventory_add_item(global.Items.mega_batteries, 3);

	player.deactivate();
	
	player.anim_state = player.AnimStates.WALK;
	
	player.dir = global.Directions.S;

	active = true;
}