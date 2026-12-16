image_xscale = Size;
image_yscale = Size;
image_angle = angle;
if(Size < 2.5){
	Size+=0.1;
}
if(angle > 0){
	angle-=1.8;
}
if(angle <=0 && Size >= 2.5){
	call_later(0.25, time_source_units_seconds, function() {
		if(room != instance_find(O_Battle,0).nextRoom){
			room_goto(instance_find(O_Battle,0).nextRoom);
			instance_destroy();
		}
	});
}