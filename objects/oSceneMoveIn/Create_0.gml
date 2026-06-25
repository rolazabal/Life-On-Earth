// Inherit the parent event
event_inherited();

priority = PRIORITY.MEDIUM;

fade_steps = 60;
d_box = noone;
bots = [];
bot_len = 0;
dummies = [];

x_positions = [
	[272],
	[256, 288],
	[240, 272, 304],
	[224, 256, 288, 320]
];

x_pos = x_positions[1];

function initialize() {
	oPlayer.deactivate();
	
	fade_out(fade_steps);
	//global.Interface.Hud.push();
	
	active = true;
}