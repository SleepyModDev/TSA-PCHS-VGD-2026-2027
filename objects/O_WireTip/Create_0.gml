held = 0;
wirelayer = layer_get_all_elements("Wires");
wires = [];
for(var i =0; i<array_length(wirelayer);i++){
	if(layer_get_element_type(wirelayer[i]) == layerelementtype_instance){
		array_push(wires, layer_instance_get_instance(wirelayer[i]));
	}
}