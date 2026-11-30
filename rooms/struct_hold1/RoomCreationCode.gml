if (instance_exists(oPlayer)) {
	oPlayer.activate();	
}

oMapper.safe = true;

oMapper.loot = [
	{item: global.Items.invisibility_juice, weight: .15},
	{item: global.Items.buff_juice, weight: .15},
	{item: global.Items.bread_crumbs, weight: .1},
	{item: global.Items.batteries, weight: .6},
];

with (oChest) {
	loot = oMapper.loot;	
}