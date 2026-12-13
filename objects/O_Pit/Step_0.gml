if(place_meeting(x,y, O_PushBox)){
	if(numofboxes < boxCounter){
		var box = instance_place(x,y, O_PushBox);
		numofboxes++;	
		instance_destroy(box.newCol);
		instance_destroy(box.secondCol);
		instance_destroy(box);
		var dumbox = instance_create_layer(x,y,"Box_Items",O_DummyBox);
		instance_destroy();
	}
}
var player = instance_find(O_PlayerOverworld , 0);
if(!player.jumping)if(player.bbox_left >= bbox_left && 
	player.bbox_right <= bbox_right && 
    player.bbox_top >= bbox_top && 
	player.bbox_bottom <= bbox_bottom){
	if(!global.onPlatform){
		player.image_alpha = 0;
		global.falling = true;
		call_later(0.5, time_source_units_seconds, function() {
			if(!global.fell){
				var fade =instance_create_layer(0,0,"Controllers",O_FadeToBl);
			}
		});
	}
}