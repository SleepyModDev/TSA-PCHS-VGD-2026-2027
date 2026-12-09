	draw_self();
if(sprite_index = S_ActivatedTile){
	draw_set_font(Font1);
	draw_set_color(c_black);
	draw_text(x,y,string(minesNear));
}