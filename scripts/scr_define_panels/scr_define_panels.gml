function scr_define_panels(){
	global.panel_types = [
		{
			charge_rate: 0.05,
			wear_rate: 0.2,
			sprite: sPanel1,
			durability: 2,
			energy: 1,
			cost: {rocks: 0, metal: 20, plastic: 20}
		},
		{
			charge_rate: 0.1,
			wear_rate: 0.2,
			sprite: sPanel2,
			durability: 3,
			energy: 2,
			cost: {rocks: 0, metal: 50, plastic: 40}
		},
		{
			charge_rate: 0.05,
			wear_rate: 0.2,
			sprite: sPanel1,
			durability: 2,
			energy: 5,
			cost: {rocks: 0, metal: 20, plastic: 20}
		},
		{
			charge_rate: 0.1,
			wear_rate: 0.2,
			sprite: sPanel2,
			durability: 5,
			energy: 3,
			cost: {rocks: 0, metal: 50, plastic: 40}
		},
	];
}