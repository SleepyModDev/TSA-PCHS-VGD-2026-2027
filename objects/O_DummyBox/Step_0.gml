if(boxtype == 1){
	var maxMove = 10;
	var Walls =[];
	for(var i = 0; i < array_length(collisions); i++){
		if (layer_get_element_type(collisions[i]) == layerelementtype_instance) {
				array_push(Walls, layer_instance_get_instance(collisions[i]));
		 }
	}
	for(var i = 0; i < array_length(Walls); i++){
		if(Walls[i].object_index = O_WallCollision){
		if(!Walls[i].boxPermiable){
			while(place_meeting(x,y - maxMove, Walls[i])){
				maxMove--;
			}
		}
		}
	}
	y -= maxMove;
	var cameraController = instance_find(O_CameraController,0);
	cameraController.interactingPos[0] = x;
	cameraController.interactingPos[1] = y;
	if(maxMove <= 0){
		instance_create_layer(x,y,"Boxes", O_PushBox);
		instance_destroy();
	}
}

