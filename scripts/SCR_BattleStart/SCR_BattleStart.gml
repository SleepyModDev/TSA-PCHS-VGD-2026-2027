function Battle_Start(enemy, texts)
{
	var plX = O_PlayerOverworld.x;
	var plY = O_PlayerOverworld.y;
	var plRoom = room;
	room_goto(RM_Battle);
	var saved_player = instance_find(O_PlayerOverworld, 0);
	instance_deactivate_object(O_PlayerOverworld);
	var battle = instance_create_layer(0,0,"Controllers",O_Battle);
	battle.playerX = plX;
	battle.playerY = plY;
	battle.playerRoom = plRoom;
	battle.savedPlayer= saved_player;
	battle.enemy=enemy;
	battle.enemytext = texts;
}