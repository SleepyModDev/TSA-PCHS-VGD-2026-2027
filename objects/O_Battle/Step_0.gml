Get_Controls();
if(KeyBackPressed){
	room_goto(playerRoom);
	instance_activate_object(O_PlayerOverworld);
}
if(!instance_exists(O_ZoomFX)){
if(KeyOnePressed){
	nextRoom = RM_WrenchRoom;
	var zoomL = instance_create_layer(-240, 135, "Controllers", O_ZoomFX);
	zoomL.angle=0;
	var zoomR = instance_create_layer(720, 135, "Controllers", O_ZoomFX);
	zoomR.angle=180;
}
}
