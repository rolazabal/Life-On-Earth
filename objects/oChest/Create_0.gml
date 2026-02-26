opened = false;
image_speed = 0;

function initialize(isOpen) {
	opened = isOpen;	
}

function open() {
	if (opened) {
		return;	
	}
	opened = true;
}