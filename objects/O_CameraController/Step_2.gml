
if(!global.ControlCannon){ // just use ControlCannon & interactingfor any scenario where camera must be taken.
	if instance_exists(O_PlayerOverworld) {Camera_Follow(O_PlayerOverworld)}
	else {x=0;y=0}
}else{
	var ix = interactingPos[0] - ViewWidthHalf;
	var iy = interactingPos[1] - ViewHeightHalf;
	ix = clamp(ix, 0, room_width - camera_get_view_width(view_camera[0]));
	iy = clamp(iy, 0, room_height - camera_get_view_height(view_camera[0]));
	x = ix;
	y=iy;
}


camera_set_view_pos(view_camera[0], x, y)
