if(place_meeting(x,y, O_PushBox)){
		var box = instance_place(x,y, O_PushBox);
		if(box.btype ==1){if(box.bbox_left >= bbox_left && 
		box.bbox_right <= bbox_right && 
		box.bbox_top + 32 >= bbox_top && 
		box.bbox_bottom <= bbox_bottom){
			if(!box.onBox){	
				var dumbox = instance_create_layer(box.x,box.y,"Box_Items",O_DummyBox);
				instance_destroy(box.newCol);
				instance_destroy(box.secondCol);
				instance_destroy(box);
			}
		}}else{
			if(box.bbox_left >= bbox_left && 
				box.bbox_right <= bbox_right && 
				box.bbox_top >= bbox_top && 
				box.bbox_bottom <= bbox_bottom){
				if(!box.onBox){	
					instance_destroy(box.newCol);
					instance_destroy(box.secondCol);
					instance_destroy(box);
				}
			}
		}
}
var player = instance_find(O_PlayerOverworld , 0);
if(!player.jumping && !player.onBox)if(player.bbox_left >= bbox_left && 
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