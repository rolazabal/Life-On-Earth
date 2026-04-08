index = 0;

function refresh() {
	// sprite
	var panel = global.data.Cluster.panels[index];
	sprite_index = sPanelWork;
	
	if (!panel.active) {
		return;	
	}
	
	sprite_index = global.panel_types[panel.type].sprite;
	image_speed = 0;
	
	if (panel.efficiency >= 66) {
		image_index = 0;		
	} else if (panel.efficiency >= 33) {
		image_index = 1;
	} else {
		image_index = 2;
	}
}

/*
function repair() {
	//global.data.Cluster.panels[index].efficiency = 100;
	refresh();
}
*/

function clock_update() {
	show_debug_message("clock update");
}