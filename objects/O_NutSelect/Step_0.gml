Get_Controls();
if(nutnum > 1){
	if(KeyLeftPressed){
		nutnum--;
	}
}
if(nutnum < 7){
	if(KeyRightPressed){
		nutnum++;
	}
}
x = nuts[nutnum-1].x;
if(yMove){
	if(y > 189){
		y-= 0.25;
	}else{
		yMove =false;	
}}
if(!yMove){
	if(y < 195){
		y+= 0.25;
	}else{
		yMove = true;
}}
if(KeySelectPressed){
	for(var i = 0; i < array_length(crookedNut); i++){
		if(nutnum == crookedNut[i]){
			array_push(fixing,nutnum);
		}
	}
}
if(array_length(fixing) > 0){
	for(var i = 0; i < array_length(fixing); i++){
		if(nuts[fixing[i]-1].image_xscale > 1){
			nuts[fixing[i]-1].image_xscale-= 0.02;
			nuts[fixing[i]-1].image_yscale-= 0.02;
			nuts[fixing[i]-1].image_angle-= (anglednuts[i] / 10);
		}else if(nuts[fixing[i]-1].image_xscale <= 1){
			for(var j = 0; j < array_length(crookedNut); j++){
				if(crookedNut[j] == fixing[i]){
					array_delete(crookedNut, j, 1);
				}
			}
			array_delete(fixing, i, 1);
		}
	}
}
if(array_length(crookedNut) == 0){
	//WINHERE
}