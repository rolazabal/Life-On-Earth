function scr_define_items(){
	global.Items = {
		batteries: {
			name: "batteries",
			cost: {rock: 5},
			description: "Consuming these restores 2 health points.",
			use_script: scr_use_batteries
		},
		unobtainium: {
			name: "game completion",
			cost: {rock: 15, metal: 15, plastic: 15},
			description: "You know what you're ultimate goal is.",
			use_script: noone
		},
		mega_batteries: {
			name: "mega batteries",
			cost: {metal: 5},
			description: "Consuming these restores 4 health points.",
			use_script: scr_use_mega_batteries
		},
	};
}