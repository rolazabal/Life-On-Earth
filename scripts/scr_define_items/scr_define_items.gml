function scr_define_items(){
	global.Items = {
		batteries: {
			name: "batteries",
			cost: {rock: 5},
			description: "Consuming these restores 2 health points.",
			use_script: scr_use_batteries
		},
		unobtainium: {
			name: "unobtainium",
			cost: {rock: 1, metal: 1, plastic: 1},
			description: "Useless...",
			use_script: noone
		},
	};
}