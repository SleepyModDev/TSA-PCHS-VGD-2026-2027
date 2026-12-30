function SCR_BoxButton03(){
//inst_154538EA
var player = instance_find(O_PlayerOverworld, 0);
	var cam = instance_find(O_CameraController, 0);
	pad = inst_154538EA;
	var jpad = inst_5F081F06;
	show_debug_message(timer);
	if(place_meeting(x,y,O_PushBox)){
			if(timer == 0){
				global.ControlCannon = true;
			global.FreezePlayer = true;
				cam.interactingPos[0] = player.x;
				cam.interactingPos[1] = player.y;

			}
			if(timer >= 15 && timer < 18){
					var gx = player.x -jpad.x;
					var gy = player.y -jpad.y;
					show_debug_message(gx);
					cam.interactingPos[0] -= gx/3;
					cam.interactingPos[1] -= gy/3;
			}
			if(timer >= 20 && timer < 30){
					jpad.image_angle-=9;
			}
			if(timer >= 35&& timer < 60){
					var gx =jpad.x-pad.x;
					var gy = jpad.y-pad.y;
					cam.interactingPos[0] -= gx/25;
					cam.interactingPos[1] -= gy/25;
			}
			if(timer>= 63 && timer <73){
				pad.image_angle-=9;
			}
			if(timer > 75 && timer < 100){
				var gx =pad.x-player.x;
				var gy = pad.y-player.y;
				cam.interactingPos[0] -= gx/25;
				cam.interactingPos[1] -= gy/25;
			}
		if(timer ==100){
			global.ControlCannon = false;
			global.FreezePlayer = false;	
		}
		timer++;
	}else if(timer > 100){
		if(pad.image_angle < 360)pad.image_angle+=9;
		if(jpad.image_angle < 360)jpad.image_angle+=9;
		if(pad.image_angle == 360 && jpad.image_angle == 360)timer = 0;
	}
}