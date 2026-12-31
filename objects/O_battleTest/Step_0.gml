Get_Controls();
if(place_meeting(x,y,O_PlayerOverworld)){
	if(KeySelectPressed){
		battleS = true;
	}
}
if(battleS){
	Battle_Start();
}