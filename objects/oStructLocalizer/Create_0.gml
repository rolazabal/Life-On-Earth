depth = 0;

function teleport() {
	if (!instance_exists(oPlayer)) {
		exit;	
	}

	oPlayer.x = x;
	oPlayer.y = y;
	global.Interface.Camera.find_target();
	instance_destroy();
}