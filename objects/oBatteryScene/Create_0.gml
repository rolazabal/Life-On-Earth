// Inherit the parent event
event_inherited();

oCamera.disable_culling();

instance_deactivate_object(oPlayer);
instance_deactivate_object(oBot);

cursor = instance_create_layer(0, 0, "Instances", oBuildCursor);

oCamera.set_target(cursor);