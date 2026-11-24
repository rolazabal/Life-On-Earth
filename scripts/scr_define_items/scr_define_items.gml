function scr_define_items(){
	global.Items = {
		batteries: { // common
			name: "batteries",
			cost: {rock: 5},
			description: "Consuming these restores 2 energy points.",
			use_script: scr_use_batteries
		},
		mega_batteries: { // rare
			name: "mega batteries",
			cost: {metal: 5},
			description: "Consuming these restores 3 energy points.",
			use_script: scr_use_mega_batteries
		},
		invisibility_juice: { // rare
			name: "invisibility juice",
			cost: {rock: 30, metal: 20},
			description: "{y[effect]} A savory swig of this stuff lets you temporarily aviod enemy detection.",
			use_script: scr_use_invisibility_juice
		},
		buff_juice: { // common
			name : "buff juice",
			cost: {rock: 30, plastic: 20},
			description: "{y[effect]} This delectable drink temporarily increases your strength.",
			use_script: scr_use_buff_juice
		},
		hot_juice: { // common
			name: "hot juice",
			cost: {rock: 30},
			description: "{y[effect]} A scorching soda that temporarily increases your tolerance to extreme temperatures.",
			use_script: scr_use_hot_juice
		},
		bread_crumbs: { // rare
			name: "cluster locator",
			cost: {metal: 30},
			description: "{g[desert]} This device helps you find your way back to the cluster.",
			use_script: scr_use_breadcrumbs
		},
		attract_juice: { // rare
			name: "attractive juice",
			cost: {metal: 50},
			description: "{y[effect]}Just one sip of this juice temporarily turns you into a material magnet.",
			use_script: scr_use_attract_juice
		},
		bomb: {
			name: "sonic bomb", // god
			cost: {metal: 60},
			description: "{g[desert]} Clears the resources on-screen.",
			use_script: scr_use_bomb
		},
		battery: {
			name: "watch battery", // common
			cost: {rock: 1},
			description: "Consuming this restores 1 energy point.",
			use_script: scr_use_battery
		},
		attruff_juice: {
			name: "attruff juice", // god
			cost: {rock: 30, metal: 20, plastic: 20},
			description: "{y[effect]} Best juice in the game.",
			use_script: scr_use_buff_attract_juice
		},
		ultra_battery: {
			name: "ultra battery", // rare
			cost: {metal: 30},
			description: "These restore 5 energy points.",
			use_script: scr_use_ultra_batteries
		},
		lost_item: {
			name: "lost item",
			cost: {rock: 0},
			description: "",
			special_description: "There's a note on the back; \"belongs to %.\"",
			use_script: noone
		},
		locator: {
			name: "treasure locator", // god
			cost: {metal: 100},
			description: "{g[desert]} Locate treasures with this item.",
			use_script: scr_use_locator
		},
	};
}