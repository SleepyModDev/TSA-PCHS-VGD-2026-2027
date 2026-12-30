function SCR_Fade_behind_Player(extra){
	depth = (-bbox_bottom) - extra;
	var player = instance_find(O_PlayerOverworld,0);
	if(player.y<bbox_bottom + extra){
		if(place_meeting(x,y,player)){
			if(image_alpha > 0.5){
				image_alpha-=0.05;
			}
		}else{
			if(image_alpha<1){
			image_alpha+=0.05;	
		}
		}
	}else{
		if(image_alpha<1){
			image_alpha+=0.05;	
		}
	}
}