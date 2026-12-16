nutnum = 1;
nuts = [];
yMove = false;
fixnut = false;
crookedNut = [];
anglednuts = [];
fixing = [];
while(array_length(crookedNut) < 3){
	array_push(crookedNut,  irandom_range(1, 8));
}
nutAngle = irandom_range(0,2);
	while(nutnum < 8){
		if(nutnum != crookedNut[0]&& nutnum != crookedNut[1]&& nutnum != crookedNut[2]){
			array_push(nuts, instance_create_layer(48+(nutnum*48), 100, "Instances", O_Nut));
		}else{
			var nut = instance_create_layer(48+(nutnum*48), 100, "Instances", O_Nut);
			nut.image_xscale = 1.2;
			nut.image_yscale = 1.2;
			if(nutAngle == 0){
				nut.image_angle = 30;
				array_push(anglednuts,nut.image_angle);
			}
			if(nutAngle == 1){
				nut.image_angle = 200;
				array_push(anglednuts,nut.image_angle);
			}
			if(nutAngle == 2){
				nut.image_angle = 350;
				array_push(anglednuts,nut.image_angle);
			}
			array_push(nuts, nut);
		}
		nutnum++;
	}
	nutnum = 1;