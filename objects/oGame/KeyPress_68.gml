//global.debug = !global.debug;

if (!global.debug) {
	exit;	
}

inventory_add_item(global.Items.attruff_juice, 20);
inventory_add_item(global.Items.bomb, 20);
inventory_add_item(global.Items.locator, 20);
inventory_add_item(global.Items.bread_crumbs, 30);
inventory_add_item(global.Items.battery, 30);

global.data.Resources.metal += 4000;
global.data.Resources.rock += 4000;
global.data.Resources.plastic += 4000;