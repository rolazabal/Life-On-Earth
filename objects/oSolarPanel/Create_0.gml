index = 0;

function refresh() {
	var panel = global.data.Cluster.panels[index];
	sprite_index = sPanelWork;
	if (panel.active) {
		sprite_index = global.panel_types[panel.type].sprite;
	}
}

function repair() {
	global.data.Cluster.panels[index].efficiency = 100;
}