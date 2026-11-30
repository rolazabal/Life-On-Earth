event_inherited();

priority = PRIORITY.LOW;

warp_obj = noone;

fade_steps = 30;

function initialize() {
	deac(global.SCENE_UNWANTED_OBJECTS);
	
	if (warp_obj.object_index == oDoor) {
		scr_play_sfx(sfxDoor);
		warp_obj.do_open();
	}
	
	fade_out(fade_steps);
	
	active = true;
}