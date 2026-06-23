struct_index = 0;
state_index = 0;

function get_state() {
	return global.Interface.Desert.struct_state[struct_index][state_index];	
}

function set_state(state) {
	global.Interface.Desert.struct_state[struct_index][state_index] = state;
}

// called by oStructParent when generating desert the first time
function default_state() {
	return true;	
}

// code to run after create according to state
function initialize() {
	;	
}