function get_node_by_id(_node_id){
	if(_node_id != -1 && _node_id != noone){
	    with (obj_cutscene_node){
	        if (node_id == _node_id){
	            return id;
	        }
	    }
	}else{
		show_debug_message("Node " + string(_node_id) + " set as -1 or noone!")
		return noone;
	}
	//show_debug_message("Node " + string(_node_id) + " not found!")
    return noone;
}