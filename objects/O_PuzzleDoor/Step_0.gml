if(image_index == 0){
	if(!instance_exists(doorCol)){
		doorCol = instance_create_layer(x,y,"Collision",O_WallCollision);
		doorCol.image_yscale = (sprite_height / 4)/doorCol.sprite_height;
		doorCol.image_xscale = sprite_width/doorCol.sprite_width;
		
	}
}
if(instance_exists(doorCol)){
	if(image_index == 5){
		instance_destroy(doorCol);
	}
}
SCR_Fade_behind_Player(0);