if (instance_exists(oPlayer)) {
	oPlayer.activate();	
}

oMapper.safe = false;

oMapper.loot = [
	{item: global.Items.batteries, weight: .6},
	{item: global.Items.buff_juice, weight: .4},
];

with (oChest) {
	loot = oMapper.loot;	
}