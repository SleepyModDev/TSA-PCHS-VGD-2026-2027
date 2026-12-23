function SCR_BoxButton01(){
	var player = instance_find(O_PlayerOverworld, 0);
	if(place_meeting(x,y,player)){
		player.jumping = false;	
		instance_activate_object(inst_37B86946);
		instance_deactivate_layer("JumpPad1");
		instance_activate_layer("JumpPad2");
		if(!instance_exists(O_PushBox)){
		instance_create_layer(464,1280,"Boxes", O_PushBox);
		}
	}
}