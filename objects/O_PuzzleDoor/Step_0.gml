if(image_index == 0){
	if(!instance_exists(doorCol)){
		doorCol = instance_create_layer(x,y,"Collision",O_WallCollision);
		doorCol.image_yscale = (sprite_height / 2)/doorCol.sprite_height;
		doorCol.image_xscale = sprite_width/doorCol.sprite_width;
		doorCol.visible = true;
		
	}
}
if(instance_exists(doorCol)){
	if(image_index == 5){
		instance_destroy(doorCol);
	}
}