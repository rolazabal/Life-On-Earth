graves = [
	//[272, 288],
	[432, 288],
	[208, 288],
	[496, 288],
	[144, 288],
	[560, 288],
	[80, 288],
	[624, 288],
	[272, 160],
	[432, 160],
	[208, 160],
	[496, 160],
	[144, 160],
	[560, 160],
	[80, 160],
	[624, 160],
	[272, 32],
	[432, 32],
	[208, 32],
	[496, 32],
	[144, 32],
	[560, 32],
	[80, 32],
	[624, 32],
	[352, 32],
];
grave_len = array_length(graves);

function initialize() {
	var len = array_length(global.data.Cluster.grave);
	for (var i = 0; i < grave_len && i < len; i ++) {
		var grave = global.data.Cluster.grave[i];
		var pos = graves[i];
		var inst = instance_create_layer(pos[0], pos[1], "Instances", oTomb);
		inst.initialize(grave);
	}
}

initialize();