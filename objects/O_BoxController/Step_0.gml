Get_Controls();
if(type == 0){
	if(place_meeting(x,y,O_PlayerOverworld)){
		if(KeySelectPressed){
			global.ControlCannon = true;	
		}
	}
	if(global.ControlCannon){
		if(KeyBackPressed){
			global.ControlCannon = false;
		}
	}
}
if(type == 1){
	
}