index = 0;
feet = [noone, noone, noone]; // collision objects for type 4 feet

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
	} else if (panel.efficiency > 0) {
		image_index = 2;
	} else {
		image_index = 3;	
	}
	
	if (panel.type == 2) {
		y = panel._y + 32;
	}
	
	if (panel.type != 3) {
		return;	
	}
	
	if (feet[0] == noone) {
		feet[0] = instance_create_layer(x + 59, y + 59, "Instances", oSolarPanelFeet);	
	}
	
	if (feet[1] == noone) {
		feet[1] = instance_create_layer(x + 59, y + 28, "Instances", oSolarPanelFeet);	
	}
	
	if (feet[2] == noone) {
		feet[2] = instance_create_layer(x, y + 28, "Instances", oSolarPanelFeet);	
	}
}

/*
function repair() {
	//global.data.Cluster.panels[index].efficiency = 100;
	refresh();
}
*/

function clock_update() {
	//show_debug_message("clock update");
	refresh();
}

function talk() {
	var dialogue = [["{ySolar panel ", 2, 2]];
	
	var panel = global.data.Cluster.panels[index];
	
	if (!panel.active) {
		dialogue = [["{gCaution!^ Please watch your step around this zone.^ Solar panel ",2,0]];	
	}
	
	var type_str = "";
	
	if (panel.type > 3) {
		type_str = "V";
	} else if (panel.type > 2) {
		type_str = "IV";
	} else if (panel.type > 1) {
		type_str = "III";
	} else if (panel.type > 0) {
		type_str = "II";
	} else {
		type_str = "I";
	}
	
	dialogue[0][0] += type_str;
	
	scene_dialogue(dialogue, noone);
}