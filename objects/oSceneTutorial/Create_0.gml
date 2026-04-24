// Inherit the parent event
event_inherited();

priority = PRIORITY.HIGH;

fade_steps = 60;

diag = noone;

skipp = instance_create_layer(272, 784, "Instances", oCharMovement);

player_speed = oPlayer.Speeds.Walk / 2;

function initialize() {
	/*
	diag = scr_dialogue([
		["Welcome to our cluster!^ We are a commune of robots,^ like yourself,^ who look after eachother.", 2, 0],
		["Or atleast try to.^ I won't lie,^ things have been getting harder around here.", 2, 0],
		["Conditions outside of town only seem to get worse as time goes by.", 2, 0],
		["Atleast here,^ we get shelter and sustenance.", 2, 0],
		["You may have noticed those solar panels over there.^ Dorian set those up to charge our battery.", 2, 0],
		["Oh,^ Dorian is the resident tinkerer.^ They're holed up in that workshop most of the time.", 2, 0],
		["The problem is,^ we're not really capable of venturing out into the desert for materials to build more...", 2, 0],
		["And the panels we do have...^ Well,^ they're holding up but we're not sure how much longer they'll be good for.", 2, 0],
		["I'm a decent model for exploration but,^ I don't have any arms!", 2, 2],
		["Yeah,^ as the...^ sole member of the treasurehunter's guild it's...", 2, 0],
		["Hey!", 1, 2],
		["You seem well equipped for that kind of thing!^ With your arms and legs and all...^ You could really help us out,^ I mean.", 2, 0],
		["Anyway, I'll let you get acquainted now.^ I'll be in our --^sorry --^my headquarters!", 2, 0]
		
		
						["I'm a decent model for exploration but,^ I don't have any arms!", 2, 2],
				["Yeah,^ as the...^ sole member of the treasurehunter's guild it's...", 2, 0],
				["Hey!", 1, 2],
				["You seem well equipped for that kind of thing!^ With your arms and ^legs ^and all...^ You could really help us out,^ I mean.", 2, 0],
				["Anyway, I'll let you get acquainted now.^ I'll be in our--^sorry--^my headquarters!", 2, 0]
	], false);
	*/
	global.data.Progress.arrival = true;
	oPlayer.controllable = false;
	if (global.data.Settings.bgm) {
		audio_play_sound(bgmTown, 0, true);	
	}
	global.cur_bgm = bgmTown;
	active = true;
}