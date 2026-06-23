function scr_define_bots(){
	
	/*
	function Bot(name, spr_idle, spr_walk, text_spd) constructor {
			
	}
	*/
	
	// movement data
	var Speeds = {
		Creep: 1 * 16,
		Walk: 2 * 16,
		Run: 3 * 16
	};

	var Patterns = {
		Lazy: {spd: Speeds.Creep, d_range: [32, 64], t_range: [2, 4]},
		Explorer: {spd: Speeds.Walk, d_range: [96, 455], t_range: [5, 8]},
		Coffee: {spd: Speeds.Run, d_range: [10, 16], t_range: [0.2, 2]},
		Still: {spd: Speeds.Creep, d_range: [2, 16], t_range: [4, 8]}
	};
	
	global.Bots = {
		Jose: {
			name: "Jose",
			sprite: sArm,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Carmen: {
			name: "Carmen",
			sprite: sArm,
			color: c_aqua,
			text_spd: 0,
			walk_pattern: Patterns.Lazy,
			seen: false,
			fisher: false
		},
		Gladys: {
			name: "Gladys",
			sprite: sArm,
			color: c_olive,
			text_spd: 0,
			walk_pattern: Patterns.Explorer,
			seen: false,
			fisher: false
		},
		Nydia: {
			name: "Nydia",
			sprite: sMagic,
			color: c_teal,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Maria: {
			name: "Maria",
			sprite: sMagic,
			color: c_orange,
			text_spd: 0,
			walk_pattern: Patterns.Still,
			seen: false,
			fisher: false
		},
		Zulma: {
			name: "Zulma",
			sprite: sTank,
			color: c_silver,
			text_spd: 0,
			walk_pattern: Patterns.Lazy,
			seen: false,
			fisher: false
		},
		Jorge: {
			name: "Jorge",
			sprite: sTank,
			color: c_maroon,
			text_spd: 0,
			walk_pattern: Patterns.Explorer,
			seen: false,
			fisher: false
		},
		Hector: {
			name: "Hector",
			sprite: sMagic,
			color: c_lime,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Luis: {
			name: "Luis",
			sprite: sTank,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Still,
			seen: false,
			fisher: false
		},
		Gilberto: {
			name: "Gilberto",
			sprite: sTank,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Lazy,
			seen: false,
			fisher: false
		},
		Nilda: {
			name: "Nilda",
			sprite: sArm,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Explorer,
			seen: false,
			fisher: false
		},
		Carlos: {
			name: "Carlos",
			sprite: sMagic,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Lazy,
			seen: false,
			fisher: false
		},
		Victor: {
			name: "Victor",
			sprite: sArm,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Explorer,
			seen: false,
			fisher: false
		},
		Joseph: {
			name: "Joseph",
			sprite: sMagic,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Juan: {
			name: "Juan",
			sprite: sArm,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Still,
			seen: false,
			fisher: false
		},
		Miguel: {
			name: "Miguel",
			sprite: sMagic,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Explorer,
			seen: false,
			fisher: false
		},
		Yolanda: {
			name: "Yolanda",
			sprite: sTank,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Lazy,
			seen: false,
			fisher: false
		},
		Angel: {
			name: "Angel",
			sprite: sTank,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Explorer,
			seen: false,
			fisher: false
		},
		Edwin: {
			name: "Edwin",
			sprite: sTank,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Explorer,
			seen: false,
			fisher: false
		},
		Gina: {
			name: "Gina",
			sprite: sTank,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Still,
			seen: false,
			fisher: false
		},
		Sonia: {
			name: "Sonia",
			sprite: sTank,
			color: c_white,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Alessandro: {
			name: "Alessandro",
			sprite: sMagic,
			color: c_red,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		James: {
			name: "James",
			sprite: sArm,
			color: c_white,
			text_spd: 0,
			walk_pattern: Patterns.Lazy,
			seen: false,
			fisher: false
		},
		Mary: {
			name: "Mary",
			sprite: sTank,
			color: c_blue,
			text_spd: 0,
			walk_pattern: Patterns.Lazy,
			seen: false,
			fisher: false
		},
		Michael: {
			name: "Michael",
			sprite: sMagic,
			color: c_purple,
			text_spd: 0,
			walk_pattern: Patterns.Still,
			seen: false,
			fisher: false
		},
		Patricia: {
			name: "Patricia",
			sprite: sMagic,
			color: c_red,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Jeff: {
			name: "Jeff",
			sprite: sArm,
			color: c_orange,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Jennifer: {
			name: "Jennifer",
			sprite: sArm,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
		Robert: {
			name: "Robert",
			sprite: sArm,
			color: c_green,
			text_spd: 0,
			walk_pattern: Patterns.Coffee,
			seen: false,
			fisher: false
		},
	};
}