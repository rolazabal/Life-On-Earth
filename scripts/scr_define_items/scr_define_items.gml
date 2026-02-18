function scr_define_items(){
	global.Items = {
		batteries: {
			name: "batteries",
			cost: {rock: 20},
			description: "Consuming these heals 2 health points.",
			use_script: noone
		},
		dog: {
			name: "dog",
			cost: {rock: 15, metal: 15, plastic: 15},
			description: "Useless...",
			use_script: noone
		},
	};
}