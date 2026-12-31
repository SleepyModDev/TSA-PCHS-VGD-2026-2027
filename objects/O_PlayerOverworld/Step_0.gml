Get_Controls() // get controls

if instance_exists(O_Textbox) or instance_exists(O_Warp) or instance_exists(O_SoundPlayer) {global.FreezePlayer = true} else {global.FreezePlayer = false}

if(instance_exists(O_tightRope) && instance_exists(O_tightRopeCorner)||instance_exists(O_DummyBox) || instance_exists(O_ConveyorBelt)){
	if(place_meeting(x,y, O_tightRope)||place_meeting(x,y, O_tightRopeCorner)||place_meeting(x,y, O_DummyBox)|| place_meeting(x,y,O_ConveyorBelt)){
		onBox = true;
		if(place_meeting(x,y,O_ConveyorBelt))y-=2;
	}else{
		onBox = false;	
	}
}

if(!global.falling)if(!global.ControlCannon)if (!global.FreezePlayer && !jumping) {Player_Free()} // player state (add state machine later if needed)

//check if moved (used for animation control)
	if PrevX != x && !global.FreezePlayer {MovedX = true}
	if PrevY != y && !global.FreezePlayer {MovedY = true}
	
	if (!MovedX && !MovedY) or global.FreezePlayer
	{
		sprite_index = S_PlayerIdle
		image_speed = 0
		image_index = FaceDir
	}
	if MovedX && !MovedY && !global.FreezePlayer
	{
		if PrevX > x {sprite_index = S_PlayerWalkL; FaceDir = 2}
		if PrevX < x {sprite_index = S_PlayerWalkR; FaceDir = 0}
		image_speed = 1
		if PreviousSprite != sprite_index {image_index = 0}
	}
	if MovedY && !global.FreezePlayer
	{
		if PrevY > y {sprite_index = S_PlayerWalkU; FaceDir = 1}
		if PrevY < y {sprite_index = S_PlayerWalkD; FaceDir = 3}
		image_speed = 1
		if PreviousSprite != sprite_index {image_index = 0}
	}
	
	PreviousSprite = sprite_index
	depth = -y
	if(global.fell){
		x=global.LastSafeSpotX;
		y=global.LastSafeSpotY;
		if(!instance_exists(O_FadeToBl)){
			image_alpha = 1;
			global.fell = false;
			global.falling = false;
		}
	}