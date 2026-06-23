// check for inputs
if (global.down_press || global.up_press) {
	select(global.down_press, false);
	held = !global.up_press;
	alarm[0] = global.held_initial_steps;
}