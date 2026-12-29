function SCR_BoxButton01(){
	var player = instance_find(O_PlayerOverworld, 0);
	var cam = instance_find(O_CameraController, 0);
	var door = instance_find(O_PuzzleDoor, 0);
	if(place_meeting(x,y,player)){
		player.jumping = false;	
		instance_activate_object(inst_37B86946);
		instance_deactivate_layer("JumpPad1");
		instance_activate_layer("JumpPad2");
		if(!instance_exists(O_PushBox)){
			instance_create_layer(464,1280,"Boxes", O_PushBox);
		}
	}
	if(place_meeting(x,y,O_PushBox)){
		if(timer >= 15&& timer < 45){
				var gx =x- door.x;
				var gy = y- door.y;
				cam.interactingPos[0] -= gx/30;
				cam.interactingPos[1] -= gy/30;
		}
		if(timer == 55||timer == 57||timer == 59||timer == 61||timer == 63){
			door.image_index++;
		}
		if(timer >= 70 && timer < 80){
			var gx =door.x - player.x;
			var gy =door.y - player.y;
			cam.interactingPos[0] -= gx/10;
			cam.interactingPos[1] -= gy/10;
		}
		if(timer == 80){
			global.ControlCannon = false;	
		}
		timer++;
	}
}