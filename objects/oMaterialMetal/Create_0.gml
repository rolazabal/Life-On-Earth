event_inherited();

function collect() {
	if (!onFloor) {
		return;	
	}
	global.data.Resources.metal ++;
	scr_play_sfx(sfxPickup);
	instance_destroy();	
}