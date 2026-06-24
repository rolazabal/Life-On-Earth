event_inherited();

priority = PRIORITY.MEDIUM;

warp_obj = noone;

fade_steps = 30;

unwanted = [oPlayer, oEnemy, oFlame, oDrill];

function initialize() {
	deac(unwanted);
	
	if (warp_obj.object_index == oDoor) {
		scr_play_sfx(sfxDoor);
		warp_obj.do_open();
	}
	
	fade_out(fade_steps);
	
	active = true;
}