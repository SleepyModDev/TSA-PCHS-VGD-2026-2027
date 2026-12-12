var player = instance_find(O_PlayerOverworld, 0)
	if(instance_exists(player)) {
		player.x = playerX;
		player.y = playerY;
		instance_destroy();
	}