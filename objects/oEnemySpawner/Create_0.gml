// Inherit the parent event
event_inherited();

enemy = noone;

function spawn() {
	if (enemy != noone) {
		return;	
	}
	enemy = instance_create_layer(x, y, "Instances", oSentry);
	enemy.spawner = id;
}

function deactivate() {
	set_state(false);	
}