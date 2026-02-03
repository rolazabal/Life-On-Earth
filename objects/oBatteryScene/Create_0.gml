// Inherit the parent event
event_inherited();

instance_deactivate_object(oCamera);
instance_deactivate_layer("Instances");

cursor = instance_create_layer(0, 0, "Instances", oBuildCursor);