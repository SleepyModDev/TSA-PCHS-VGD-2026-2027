function SCR_SmallEnemyMove(area, Speed){
	 if (path_index == -1 && irandom_range(1, 50) == 50) {
		 mp_grid_add_instances(global.aiGrid, O_WallCollision, false);
		mp_grid_add_instances(global.aiGrid, O_Pit, false);
       
        var half = floor(area / 2);
        var target_x = x + (irandom_range(-half, half) * 16);
        var target_y = y + (irandom_range(-half, half) * 16);
        
        
        target_x = (target_x / 16) * 16 + 16;
        target_y = (target_y / 16) * 16 + 16;

        
        var my_path = path_add();
        if (mp_grid_path(global.aiGrid, my_path, x, y, target_x, target_y, true)) {
           
            path_start(my_path, 2 * Speed, path_action_stop, true);
        } else {
            path_delete(my_path);
        }
    }
}