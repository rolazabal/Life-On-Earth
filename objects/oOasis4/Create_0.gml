depth = 250;

var block = instance_create_layer(x + 32, y, "Instances", oCollisionBox);
block.image_xscale = 2;
block = instance_create_layer(x, y + 32, "Instances", oCollisionBox);
block.image_xscale = 4;
block.image_yscale = 2;
block = instance_create_layer(x + 32, y + 96, "Instances", oCollisionBox);
block.image_xscale = 2;