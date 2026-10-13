struct_index = 0;
state_index = 0;
fallback = true;

function get_state() {
	if (room != rDesert) {
		return fallback;	
	}
	
	return global.Interface.Desert.struct_state[struct_index][state_index];	
}

function set_state(state) {
	if (room != rDesert) {
		fallback = state;	
	}
	
	global.Interface.Desert.struct_state[struct_index][state_index] = state;
}

// called by oStructParent when generating desert the first time
function default_state() {
	return true;	
}

// code to run after create according to state
function initialize(recreate) {
	;	
}