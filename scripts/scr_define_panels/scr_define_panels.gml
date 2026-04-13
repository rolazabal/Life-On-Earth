function scr_define_panels(){
	global.panel_types = [
		{
			charge_rate: 0.07,
			wear_rate: 0.3,
			sprite: sPanel1,
			durability: 2,
			energy: 1,
			cost: {rock: 0, metal: 10, plastic: 20}
		},
		{
			charge_rate: 0.12,
			wear_rate: 0.1,
			sprite: sPanel2,
			durability: 3,
			energy: 2,
			cost: {rock: 0, metal: 20, plastic: 40}
		},
		{
			charge_rate: 0.5,
			wear_rate: 0.3,
			sprite: sPanel3,
			durability: 2,
			energy: 5,
			cost: {rock: 20, metal: 40, plastic: 20}
		},
		{
			charge_rate: 0.35,
			wear_rate: 0.05,
			sprite: sPanel4,
			durability: 5,
			energy: 3,
			cost: {rock: 60, metal: 60, plastic: 60}
		},
	];
}