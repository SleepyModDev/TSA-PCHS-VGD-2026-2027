Get_Controls();
var player = instance_find(O_PlayerOverworld , 0);
dir = image_angle;
if(!player.jumping)if(place_meeting(x,y, player)){
	global.onPlatform = true;
	player.jumping = true;
	player.jumped = id;
	count = -32
	
}else if(!place_meeting(x,y, player)){
	global.onPlatform = false;
}

if(player.jumping && player.jumped == id){
	if(count >= 32){
		count = -32;
		player.jumping = false;	
	}else{
		player.movedir = dir;
		player.jmpCnt = count;
		with(player){
			if(!place_meeting(x + (2.125*cos(((movedir+90) * pi)/180)), y, O_WallCollision)){
				x += 2.125*cos(((movedir+90) * pi)/180);
			}else{
				do x=x+sign(2.125*cos(((movedir+90) * pi)/180)); until place_meeting(x, y, O_WallCollision)
				x=x-sign(2.125*cos(((movedir+90) * pi)/180))
			}
			if(!place_meeting(x, y - (2.125*sin(((movedir+90) * pi)/180) - (jmpCnt /8)), O_WallCollision)){
				y -= 2.125*sin(((movedir+90) * pi)/180) - (jmpCnt /8);
			}else{
				do y=y-sign(2.125*sin(((movedir+90) * pi)/180) - (jmpCnt /8)); until place_meeting(x, y, O_WallCollision)
				y=y+sign(2.125*sin(((movedir+90) * pi)/180) - (jmpCnt /8))
			}
		}
		count++;
	}
}