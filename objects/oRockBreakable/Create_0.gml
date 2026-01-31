depth = scr_get_depth("Instances");

index = 0;
max_hp = 3;
Materials = {
	Rock: oMaterialRock
};
material = Materials.Rock;

// animation
shake_time = 10;
x_shake = 0;
y_shake = 0;

function shake() {
	x_shake = random_range(0, 4);
	y_shake = random_range(0, 4);
}

function hit() {
	instance_create_layer(x, y, "Instances", oImpact);
	yeild = round(random_range(1, 2));
	repeat(yeild) {
		instance_create_layer(x, y, "Instances", material);
	}
	if (-- oDesert.res_dict[index] < 1) {
		instance_destroy();
	}
	alarm[0] = shake_time;	
}