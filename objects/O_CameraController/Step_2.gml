
if(!global.ControlCannon){ // just use ControlCannon & interactingfor any scenario where camera must be taken.
	if instance_exists(O_PlayerOverworld) {Camera_Follow(O_PlayerOverworld)}
	else {x=0;y=0}
}else{
	x = interactingPos[0] - ViewWidthHalf;
	y = interactingPos[1] - ViewHeightHalf;
}


camera_set_view_pos(view_camera[0], x, y)
