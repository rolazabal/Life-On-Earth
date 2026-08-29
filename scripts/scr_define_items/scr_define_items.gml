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
			description: "A savory swig of this stuff lets you temporarily aviod enemy detection.",
			use_script: scr_use_invisibility_juice
		},
		buff_juice: {
			name : "buff juice",
			cost: {rock: 30, plastic: 20},
			description: "This delectable drink temporarily increases your strength.",
			use_script: scr_use_buff_juice
		},
		hot_juice: {
			name: "hot juice",
			cost: {rock: 30},
			description: "A scorching soda that temporarily increases your tolerance to extreme temperatures.",
			use_script: scr_use_hot_juice
		},
		bread_crumbs: {
			name: "cluster locator",
			cost: {metal: 30},
			description: "This device helps you find your way back to the cluster. {g[desert use only]",
			use_script: scr_use_breadcrumbs
		},
		attract_juice: {
			name: "attractive juice",
			cost: {metal: 20},
			description: "Just one sip of this juice temporarily turns you into a material magnet.",
			use_script: scr_use_attract_juice
		},
		bomb: {
			name: "sonic bomb",
			cost: {metal: 50},
			description: "Clears the resources on-screen. {g[desert use only]",
			use_script: scr_use_bomb
		},
		battery: {
			name: "watch battery",
			cost: {rock: 1},
			description: "Consuming this restores 1 energy point.",
			use_script: scr_use_battery
		},
		attruff_juice: {
			name: "attruff juice",
			cost: {rock: 30, metal: 20, plastic: 20},
			description: "Best juice in the game.",
			use_script: scr_use_buff_attract_juice
		},
		ultra_battery: {
			name: "ultra battery",
			cost: {metal: 20},
			description: "These restore 6 energy points.",
			use_script: scr_use_ultra_batteries
		},
		lost_item: {
			name: "lost item",
			cost: {rock: 0},
			description: "",
			use_script: noone
		},
		locator: {
			name: "treasure locator",
			cost: {metal: 100},
			description: "Locate treasures with this item. {g[desert use only]",
			use_script: scr_use_locator
		},
	};
}