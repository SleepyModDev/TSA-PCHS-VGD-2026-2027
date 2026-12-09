function Battle_Start()
{
	var plX = O_PlayerOverworld.x;
	var plY = O_PlayerOverworld.y;
	var plRoom = room;
	room_goto(RM_Battle)
	instance_create_layer(0,0,"Controllers",O_Battle_OLD/*,[
		//playerX = plX,
		//playerY = plY,
		//playerRoom = plRoom
		]*/);

}