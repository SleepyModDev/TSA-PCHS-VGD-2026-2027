function SCR_BoxButton04(){
//inst_2FDBDD33
var player = instance_find(O_PlayerOverworld, 0);
	var cam = instance_find(O_CameraController, 0);
	var door = inst_2FDBDD33;
			if(timer == 0){
				global.ControlCannon = true;
			global.FreezePlayer = true;
				cam.interactingPos[0] = player.x;
				cam.interactingPos[1] = player.y;

			}
			if(timer >= 15 && timer < 45){
					var gx = player.x -door.x;
					var gy = player.y -door.y;
					cam.interactingPos[0] -= gx/30;
					cam.interactingPos[1] -= gy/30;
			}
			if(timer == 50||timer == 52||timer == 54||timer == 56||timer == 58){
				door.image_index++;
			}if(timer >= 60&& timer < 90){
					var gx =door.x-player.x;
					var gy = door.y-player.y;
					cam.interactingPos[0] -= gx/30;
					cam.interactingPos[1] -= gy/30;
			}
		if(timer ==90){
			global.ControlCannon = false;
			global.FreezePlayer = false;	
			anim = false;
		}
		timer++;
}