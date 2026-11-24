depth = 250;

var block = instance_create_layer(x + 32, y, "Instances", oCollisionBox);
block.image_xscale = 3;
block = instance_create_layer(x, y + 32, "Instances", oCollisionBox);
block.image_xscale = 3;
block = instance_create_layer(x, y + 64, "Instances", oCollisionBox);
block.image_xscale = 2;
block.image_yscale = 2;
block = instance_create_layer(x, y + 128, "Instances", oCollisionBox);
block.image_xscale = 3;
block = instance_create_layer(x + 32, y + 160, "Instances", oCollisionBox);
block.image_xscale = 6;
block = instance_create_layer(x + 64, y + 192, "Instances", oCollisionBox);
block.image_xscale = 3;
block = instance_create_layer(x + 160, y + 128, "Instances", oCollisionBox);
block.image_xscale = 2;
block = instance_create_layer(x + 192, y + 96, "Instances", oCollisionBox);