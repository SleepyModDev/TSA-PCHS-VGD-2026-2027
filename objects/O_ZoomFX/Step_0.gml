image_angle = angle;
if(angle = 0){
	if(firstMove){
		if(x < 0){
			x+=12;
		}else{
			call_later(0.2, time_source_units_seconds, function() {
				firstMove = false;
				if(!instance_exists(O_Zoom)){
					var zoom =instance_create_layer(240,135,"Controllers",O_Zoom);
					zoom.angle = 45;
					zoom.Size = 0.01;
				}
				});
		}
	}else{
		if(x > -240){
			x-=12;
		}else instance_destroy();
	}
}
if(angle = 180){
	if(firstMove){
		if(x > 480){
			x-=12;
		}else call_later(0.2, time_source_units_seconds, function() {firstMove = false;});
	}else{
		if(x < 720){
			x+=12;
		}else instance_destroy();
	}
}