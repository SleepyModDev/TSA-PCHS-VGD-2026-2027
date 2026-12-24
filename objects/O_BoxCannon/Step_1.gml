if(!hasCol){
	col = instance_create_layer(x,y,"Collision", O_WallCollision);
	col.image_xscale = .59375;
	col.image_yscale = .59375;
	col.boxPermiable = true;
	hasCol = true;
	
}
var cameraController = instance_find(O_CameraController,0);
if(global.ControlCannon && !posSaved){
	cameraController.interactingPos[0] = startingPos[0];
	cameraController.interactingPos[1] = startingPos[1];
	posSaved = true;
}
