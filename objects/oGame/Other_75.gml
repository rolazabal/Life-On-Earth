var _maxpads = gamepad_get_device_count();

var check = false;
for (var i = 0; i < _maxpads; i++) {
    if (gamepad_is_connected(i)) {
		check = true;
		break;
    }
}

global.control_lingo = (check) ? global.ControlLingos.Gamepad : global.ControlLingos.Keyboard;