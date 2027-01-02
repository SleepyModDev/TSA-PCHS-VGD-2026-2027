Get_Controls();
if(KeyRightHeld)x+=2;
if(KeyLeftHeld)x-=2;
var nextpos = [];
for(var i =0; i< array_length(wires);i++){
	if(x-i> wires[i].x || x+i<wires[i].x ){
		wires[i].x = x - i*sign(x- wires[i].x);
	}
	if(i == 0)array_push(nextpos,x);
	if(i > 0)array_push(nextpos,wires[i-1].x);
}
for(var i =0; i< array_length(wires);i++){
	wires[i].x = nextpos[i];
}