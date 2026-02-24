event_inherited();

function collect() {
	if (!onFloor) {
		return;	
	}
	global.data.Resources.rock ++;
	scr_play_sfx(sfxPickup);
	instance_destroy();	
}