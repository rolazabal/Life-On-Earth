function scr_define_items(){
	global.Items = {
		batteries: {
			name: "batteries",
			cost: {rock: 5},
			description: "Consuming these restores 2 energy points.",
			use_script: scr_use_batteries
		},
		mega_batteries: {
			name: "mega batteries",
			cost: {metal: 5},
			description: "Consuming these restores 4 energy points.",
			use_script: scr_use_mega_batteries
		},
		invisibility_juice: {
			name: "invisibility juice",
			cost: {rock: 30, metal: 20},
			description: "A savory swig of this stuff lets you aviod enemy detection temporarily.",
			use_script: scr_use_invisibility_juice
		},
		buff_juice: {
			name : "buff juice",
			cost: {rock: 30, plastic: 20},
			description: "This delectable drink increases your strength temporarily.",
			use_script: scr_use_buff_juice
		},
		hot_juice: {
			name: "hot juice",
			cost: {rock: 30},
			description: "A scorching soda that increases your tolerance to extreme temperatures temporarily.",
			use_script: scr_use_hot_juice
		},
		bread_crumbs: {
			name: "bread crumbs",
			cost: {rock: 10},
			description: "These help you find your way back to the cluster. {g[desert use only]",
			use_script: scr_use_breadcrumbs
		},
		attract_juice: {
			name: "attractive juice",
			cost: {metal: 20},
			description: "A juice for people with L names, e.g. Luigi, Linguini, Lettuce, etc.",
			use_script: scr_use_attract_juice
		},
	};
}