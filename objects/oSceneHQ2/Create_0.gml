// Inherit the parent event
event_inherited();

FILE_DIAG = "SCENE_HQ2";
PLAYER_SPD = 32;
SKIPP_SPD = 32;
PAUSE_STEPS = 30;
C_ALARM = 2;
SKIPP_X = 352;
SKIPP_Y = 128;
priority = PRIORITY.LOW;

diag = noone;
skipp = noone;
player = noone;

function initialize() {
	player.deactivate();
	
	global.Interface.Dialogue.load_diag(FILE_DIAG);
	
	if (global.data.Player.hp != global.data.Player.max_hp) {
		diag = scr_dialogue(fetch_diag("line1"), false);
		
		scene_generic(oSceneMenu);
		
		var next_scene = scene_generic(oSceneHQ2);
			
		next_scene.player = player;
		next_scene.skipp = skipp;
	} else {
		seq = 1;
		
		global.data.Progress.has_sword = true;
		
		diag = scr_dialogue(fetch_diag("line2"), false);
	}
	
	active = true;
}