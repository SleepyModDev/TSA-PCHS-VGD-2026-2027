
var player = instance_find(O_PlayerOverworld , 0);
if(!player.jumping)if(place_meeting(x,y, player)){
	player.jumping = true;
	player.jumped = id;
	count = -32
}

if(player.jumping && player.jumped == id){
	if(count >= 32){
		count = -32;
		player.jumping = false;	
	}else{
		player.x += 2*cos(((dir+90) * pi)/180);
		player.y -= 2*sin(((dir+90) * pi)/180) - (count /8);
		count++;
	}
}