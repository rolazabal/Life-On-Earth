// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

FILE_DIAG = "BOTS";

fade_steps = 60;
d_box = noone;
bots = [];
bot_len = 0;
dummies = [];

PLAYER_X = 272;
PLAYER_Y = 880;
BOT_Y = 805;

x_positions = [
	[272],
	[256 - 8, 288 + 8],
	[240 - 8, 272, 304 + 8],
	[224 - 16, 256 - 8, 288 + 8, 320 + 16]
];

bot_index = 0;
dialogue = [[]];
diag_len = 0;

x_pos = x_positions[1];

function initialize() {
	oPlayer.deactivate();
	
	fade_out(fade_steps);
	//global.Interface.Hud.push();
	
	dialogue = fetch_diag("move-in");
	diag_len = array_length(dialogue);
	
	active = true;
}