event_inherited();

priority = PRIORITY.MEDIUM;

warp_obj = noone;

fade_steps = 30;

function initialize() {
	oPlayer.deactivate();
	if (warp_obj.object_index == oDoor) {
		scr_play_sfx(sfxDoor);
		with(warp_obj) {
			alarm[0] = animation_steps;
		}
	}
	with (oEnemy) {
		deactivate();	
	}
	active = true;
}