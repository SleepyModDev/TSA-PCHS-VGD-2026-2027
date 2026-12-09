Get_Controls();
if(!battleS && place_meeting(x,y,O_PlayerOverworld)){
	if(KeySelectPressed){
		battleS = true;
	}
}
if(battleS){
	Battle_Start();
}