function scr_define_panels(){
	global.panel_types = [
		{
			charge_rate: 0.3,
			wear_rate: 0.02,
			sprite: sPanel1,
			durability: 2,
			energy: 1,
			cost: {rock: 0, metal: 20, plastic: 40},
			repair_cost: {rock: 0, metal: 10, plastic: 20},
			upgrade_cost: {rock: 5, metal: 15, plastic: 20},
		},
		{
			charge_rate: 0.5,
			wear_rate: 0.01,
			sprite: sPanel2,
			durability: 3,
			energy: 2,
			cost: {rock: 10, metal: 30, plastic: 40},
			repair_cost: {rock: 5, metal: 15, plastic: 20},
			upgrade_cost: {rock: 20, metal: 20, plastic: 10},
		},
		{
			charge_rate: 2,
			wear_rate: 0.02,
			sprite: sPanel3,
			durability: 2,
			energy: 5,
			cost: {rock: 40, metal: 40, plastic: 20},
			repair_cost: {rock: 20, metal: 20, plastic: 10},
			upgrade_cost: {rock: 20, metal: 25, plastic: 20},
		},
		{
			charge_rate: 1.5,
			wear_rate: 0.006,
			sprite: sPanel4,
			durability: 5,
			energy: 3,
			cost: {rock: 40, metal: 50, plastic: 40},
			repair_cost: {rock: 20, metal: 25, plastic: 20},
			upgrade_cost: {rock: 666, metal: 666, plastic: 666},
		},
	];
}