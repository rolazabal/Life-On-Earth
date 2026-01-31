// Inherit the parent event
event_inherited();

instance_deactivate_layer("Instances");
instance_deactivate_object(oPlayer);

cursor = instance_create_layer(0, 0, "Instances", oBuildCursor);