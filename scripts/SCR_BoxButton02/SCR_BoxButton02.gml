function SCR_BoxButton02(){
	var player = instance_find(O_PlayerOverworld, 0);
	var cam = instance_find(O_CameraController, 0);
	var door = inst_72E38F0B;
	if(place_meeting(x,y,O_PushBox)){
		
			if(timer == 0){
				cam.interactingPos[0] = player.x;
				cam.interactingPos[1] = player.y;
				global.ControlCannon = true;
			global.FreezePlayer = true;
			}
			if(timer >= 15 && timer < 45){
					var gx = player.x -240;
					var gy = player.y -784;
					cam.interactingPos[0] -= gx/30;
					cam.interactingPos[1] -= gy/30;
			}if(timer == 45){
				instance_activate_object(inst_47D28CA7);
				pad = inst_47D28CA7;
				pad.image_alpha = 0;
				pad.image_xscale = 0.5;
				pad.image_yscale = 0.5;
			}
			if(timer >= 45 && timer < 55){
					pad.image_alpha += 0.1;
					pad.image_xscale+=0.05;
					pad.image_yscale+=0.05;
			}
			if(timer >= 60&& timer < 90){
					var gx =pad.x-door.x;
					var gy = pad.y-door.y;
					cam.interactingPos[0] -= gx/30;
					cam.interactingPos[1] -= gy/30;
			}
			if(timer == 100||timer == 102||timer == 104||timer == 106||timer == 108){
				door.image_index++;
			}
			if(timer >= 115 && timer < 145){
				var gx =door.x - player.x;
				var gy =door.y - player.y;
				cam.interactingPos[0] -= gx/30;
				cam.interactingPos[1] -= gy/30;
			}
		if(timer ==145){
			global.ControlCannon = false;
			global.FreezePlayer = false;	
		}
		timer++;
	}else{
		instance_deactivate_object(pad);
		door.image_index = 0;
		timer = 0;	
	}
}