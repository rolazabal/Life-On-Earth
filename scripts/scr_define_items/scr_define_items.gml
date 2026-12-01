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
			description: "{y[effect]} This drink makes you temporarily undetectable to enemies.",
			use_script: scr_use_invisibility_juice
		},
		buff_juice: { // common
			name : "strength juice",
			cost: {rock: 30, plastic: 20},
			description: "{y[effect]} This drink temporarily increases your strength.",
			use_script: scr_use_buff_juice
		},
		hot_juice: { // common
			name: "heat juice",
			cost: {rock: 30},
			description: "{y[effect]} This drink makes you temporarily immune to sun damage.",
			use_script: scr_use_hot_juice
		},
		bread_crumbs: { // rare
			name: "cluster locator",
			cost: {metal: 30},
			description: "{g[desert]} This device helps you find your way back to the cluster.",
			use_script: scr_use_breadcrumbs
		},
		attract_juice: { // rare
			name: "magnet juice",
			cost: {metal: 50},
			description: "{y[effect]} This drink makes you temporarily attract materials.",
			use_script: scr_use_attract_juice
		},
		bomb: {
			name: "sonic bomb", // god
			cost: {metal: 60},
			description: "{g[desert]} This device emits a super sonic wave that breaks any resources nearby.",
			use_script: scr_use_bomb
		},
		battery: {
			name: "watch battery", // common
			cost: {rock: 1},
			description: "Consuming this restores 1 energy point.",
			use_script: scr_use_battery
		},
		attruff_juice: {
			name: "strength + magnet juice", // god
			cost: {rock: 30, metal: 20, plastic: 20},
			description: "{y[effect]} This drink combines the effects of strength and magnet juice.",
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
			special_description: "There's a note on the back; \"If lost please return to #.\"",
			use_script: noone
		},
		locator: {
			name: "treasure locator", // god
			cost: {metal: 100},
			description: "{g[desert]} This device reveals the location of treasure.",
			use_script: scr_use_locator
		},
	};
}