// Inherit the parent event
event_inherited();

priority = PRIORITY.LOW;

diag = noone;


// happens if you close the menu without using the battery
DIAG1 = [
	["Don't be so modest.^ You need it more than I do.", 2, 0],
];

DIAG2 = [
	["Better?^ Batteries of that kind are only found outside our cluster.", 2, 0],
	["Im afraid if youll need more you will have to go on your own. I can only scout out locations from here.", 2, 0],
	["Yeah btw this is the HQ. I am a treasure hunter. Follow me.", 2, 0],
];

DIAG3 = [
	// walk to desk
	["Using this device, I look at the outside to spot interesting locations", 2, 0],
	["Some times these locations contain treasure", 2, 0],
	["... Aha! there! I see a large structure!", 2, 0],
	["Now i must ask you what are your plans? will you stay with us or leave?", 2, 0],
	["If you want to stay, I implore you to go outside and find this structure and report back if you find treasuew", 2, 0],
	["Heres a sword! okay go.", 2, 0]
];

skipp = noone;

player = noone;

PLAYER_SPD = 20;
SKIPP_SPD = 20;

PAUSE_STEPS = 30;

C_ALARM = 2;

SKIPP_X = 352;
SKIPP_Y = 128;

function initialize() {
	player.deactivate();
	
	if (global.data.Player.hp != global.data.Player.max_hp) {
		diag = scr_dialogue(DIAG1, false);
		
		scene_generic(oSceneMenu);
		
		var next_scene = scene_generic(oSceneHQ2);
			
		next_scene.player = player;
		next_scene.skipp = skipp;
	} else {
		seq = 1;
		
		global.data.Progress.has_sword = true;
		
		diag = scr_dialogue(DIAG2, false);
	}
	
	active = true;
}