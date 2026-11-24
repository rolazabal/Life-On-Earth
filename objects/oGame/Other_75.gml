var _maxpads = gamepad_get_device_count();

global.pad_device = 0;

var check = false;
for (var i = 0; i < _maxpads; i++) {
    if (gamepad_is_connected(i)) {
		check = true;
		
		global.pad_device = i;
		
		break;
    }
}

global.control_lingo = (check) ? global.ControlLingos.Gamepad : global.ControlLingos.Keyboard;