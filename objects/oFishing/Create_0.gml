if (!global.data.Cluster.fishing) {
	instance_destroy();
	exit;	
}

// TODO: add dialogue mentioning other fishers in attendance ?
dialogue = [
	[["Fishing is my passion.", 2, 0]],
	[["Fishing is a way of life.", 2, 0]],
	[["I'm just here for the free food.", 2, 0]],
	[["Fishing with another bot is a really intimate experience.^ I've gotten to know more about # from the way they cast their rod,^ for example.", 2, 0]]
];

bot_locations = [
    [320, 224],
    [320, 304],
    [384, 80],
    [352, 384],
    [416, 416],
    [320, 160],
    [448, 48],
    [512, 16],
];

bots = [];

for (var i = 0; i < array_length(global.data.Cluster.bots); i ++) {
	var cur = global.data.Cluster.bots[i].bot;
	
	if (cur.fisher) {
		array_push(bots, cur);
	}
}

b_len = array_length(bots);

var i = 0;
while (i < b_len && i < 8) {
	var inst = instance_create_layer(bot_locations[i][0], bot_locations[i][1], "Instances", oSignFishTest);
	inst.bot = bots[i];
	
	if (i == 0) {
		inst.primary = true;	
	}
	
	i ++;
}

function get_dialogue() {
	var d_len = array_length(dialogue);		

	var r = round(random_range(0, d_len - 1));
	
	return dialogue[r];
}