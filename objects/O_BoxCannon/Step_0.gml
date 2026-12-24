Get_Controls();
if(!hasBox){
	var box = instance_nearest(x, y, O_PushBox);
	if(place_meeting(x,y, box)){
		hasBox = true;
		instance_destroy(box.newCol);
		instance_destroy(box);
	}
}else image_index =1;
if(global.ControlCannon){
	var move = [x,y];
	for(var i = 0; i < 1; i++){
	if(dir[i] != -1 && moveRadius[i] > 0){
		if(dir[i] == 0){
			if(move[i] < startingPos[i] + moveRadius[i]){
				move[i] += 6;
			}else dir[i] = 1;
		}
		if(dir[i] == 1){
			if(move[i] > startingPos[i] - moveRadius[i]){
				move[i] -= 6;
			}else dir[i] = 0;
		}
	}
	}
	x = move[0];
	y = move[1];
	col.x = x;
	col.y = y;
	if(hasBox){
	if(KeySelectPressed){
		var dumbox = instance_create_layer(x,y, "Boxes", O_DummyBox);
		dumbox.boxtype = 1;
		hasBox = false;
		image_index = 0;
	}
	}
}