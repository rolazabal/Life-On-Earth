index = 0;
type = {};

// animation
shake_time = 10;
x_shake = 0;
y_shake = 0;

function shake() {
	x_shake = random_range(0, 4);
	y_shake = random_range(0, 4);
}

function hit() {
	//instance_create_layer(x, y, "Instances", oImpact);
	yeild = round(random_range(1, 2) * type.yeild);
	repeat(yeild) {
		instance_create_layer(x, y, "Instances", type.material);
	}
	if (-- oDesert.res_dict[index] < 1) {
		instance_destroy();
	}
	scr_play_sfx(type.sfx);
	alarm[0] = shake_time;	
}