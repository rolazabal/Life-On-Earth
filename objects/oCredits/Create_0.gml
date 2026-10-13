heading_font = fLargeText;
reg_font = fText;

credits = [
	{
		heading: "Concept, Illustrations, Music,\nProgramming",
		names: [
			"Ricardo Olazabal"
		]
	},
	{
		heading: "Playtesters",
		names: [
			"Akash",
			"Alessandro",
			"Alex",
			"Alexa",
			"Andrew",
			"Anokhi",
			"Ares",
			"Avery",
			"Daniel",
			"Daniel",
			"David",
			"Derek",
			"Elizabeth",
			"Elsa",
			"Ethan",
			"Hanna",
			"Katelyn",
			"Knox",
			"Jaime",
			"Jeffrey",
			"Jalen",
			"Rey",
			"Will",
		]
	},
	{
		heading: "Special Thanks",
		names: [
			"FriendlyCosmonaut",
			"Kerry",
			"Sara Spalding",
			"You!"
		]
	}
];

TITLE_STR = "Life On Earth";
END_STR = "The End";

c_len = array_length(credits);

draw_x = global.gWidth / 2;

padding = global.gHeight / 2;
draw_y = global.gHeight + padding;

march = false;

MARCH_DELAY = 8 * 60;

alarm[0] = MARCH_DELAY;