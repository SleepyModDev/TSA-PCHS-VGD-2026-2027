depth = -50000;
if(global.falling){
if(image_alpha<1){
image_alpha+=0.05;
}else{
	global.fell = true;
	image_alpha = 0;
	instance_destroy();
}
}