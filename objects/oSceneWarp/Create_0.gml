event_inherited();

priority = PRIORITY.MEDIUM;

warp_obj = noone;

function initialize() {
	oPlayer.deactivate();
	fade_steps = 30;
	active = true;
	if (warp_obj.object_index == oDoor) {
		scr_play_sfx(sfxDoor);
		with(warp_obj) {
			alarm[0] = animation_steps;
		}
	}
}