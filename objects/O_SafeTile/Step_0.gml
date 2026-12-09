if(sprite_index == S_unactivatedTile)if(place_meeting(x,y,O_PlayerOverworld)){
	sprite_index = S_unactivatedTileMask;
	ds_list_clear(mineList);
	
	var mines = instance_place_list(x, y, O_Mine, mineList, false){
		
	}
	for (var i = 0; i < mines; i++){
       minesNear++;
    }
	sprite_index = S_ActivatedTile;
}