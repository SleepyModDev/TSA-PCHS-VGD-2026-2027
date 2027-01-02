Get_Controls();
if(KeyBackPressed){
	room_goto(playerRoom);
	instance_activate_object(O_PlayerOverworld);
}

if(activeEnemy == noone){
	activeEnemy = instance_create_layer(0,0,"Instances",enemy);
	Battle_Text("battle opening text");
}
if(showButtons && room == RM_Battle){
	for(i = 0; i< 4; i++){
		array_push(buttons,instance_create_depth(80 + (80* i),200,-100,O_BattleButton));
		buttons[i].Type = i;
	}
	showButtons = false;
}
if(array_length(buttons) >0){
	for(i = 0; i< 4; i++){
		if(i==selected){
			if(buttons[i].y > 200){
				buttons[i].y--;	
			}
		}else{
			if(buttons[i].y < 210){
				buttons[i].y++;	
			}
		}
	}
	if(selected < 3)if(KeyRightPressed)selected++;
	if(selected > 0)if(KeyLeftPressed)selected--;
	if(KeySelectPressed){
		
	}
}
if(!instance_exists(O_ZoomFX)){
if(KeyOnePressed || KeyTwoPressed || KeyThreePressed){
	for(var i = 0; i < 4; i++){
		instance_destroy(buttons[i]);	
	}
	buttons = [];
	var zoomL = instance_create_layer(-240, 135, "Controllers", O_ZoomFX);
	zoomL.angle=0;
	var zoomR = instance_create_layer(720, 135, "Controllers", O_ZoomFX);
	zoomR.angle=180;
	if(KeyOnePressed)nextRoom = RM_WrenchRoom;
	if(KeyTwoPressed)nextRoom = RM_WireScrollRoom;
}
}
