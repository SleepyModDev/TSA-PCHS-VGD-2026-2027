Get_Controls();
if(colType == 0){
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
if(colType == 1){
	if(!anim && timer < 1)if(place_meeting(x,y,O_PlayerOverworld)){
		if(KeySelectPressed){
			anim = true;
		}
	}
	if(anim)SCR_BoxButton04();
}
if(colType == 2){
	if(!anim && timer < 1)if(place_meeting(x,y,O_PlayerOverworld)){
		if(KeySelectPressed){
			anim = true;
		}
	}
	if(anim)SCR_BoxButton05();
}