/*
if (!global.data.Cluster.fishing) {
	instance_destroy();
	exit;	
}
*/

bots = [];

for (var i = 0; i < array_length(global.data.Cluster.bots); i ++) {
	var cur = global.data.Cluster.bots[i].bot;
	
	if (cur.fisher) {
		array_push(bots, cur);
	}
}

