function SCR_BoxButton06(){
	var player = instance_find(O_PlayerOverworld, 0);
	var cam = instance_find(O_CameraController, 0);
	var jpad = inst_3B42B349;
	if(place_meeting(x,y,O_PushBox)){
		
			if(timer == 0){
				cam.interactingPos[0] = player.x;
				cam.interactingPos[1] = player.y;
				global.ControlCannon = true;
			global.FreezePlayer = true;
			}
			if(timer >= 15 && timer < 45){
					var gx = player.x -jpad.x;
					var gy = player.y -jpad.y;
					cam.interactingPos[0] -= gx/30;
					cam.interactingPos[1] -= gy/30;
			}if(timer == 45){
				instance_activate_object(inst_3B42B349);
				jpad = inst_3B42B349;
				jpad.image_alpha = 0;
				jpad.image_xscale = 0.5;
				jpad.image_yscale = 0.5;
			}
			if(timer >= 45 && timer < 55){
					jpad.image_alpha += 0.1;
					jpad.image_xscale+=0.05;
					jpad.image_yscale+=0.05;
			}
			if(timer >= 60&& timer < 90){
					var gx =jpad.x-player.x;
					var gy = jpad.y-player.y;
					cam.interactingPos[0] -= gx/30;
					cam.interactingPos[1] -= gy/30;
			}

		if(timer ==90){
			global.ControlCannon = false;
			global.FreezePlayer = false;	
		}
		timer++;
	}else{
		instance_deactivate_object(jpad);
		timer = 0;	
	}
}