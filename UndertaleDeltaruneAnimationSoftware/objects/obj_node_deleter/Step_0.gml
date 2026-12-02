var node = instance_place(x,y,obj_cutscene_node);

if(node != noone && mouse_check_button_released(mb_left)){
	if(gui_mouse_hover_sprite(x,y,spr_trashcan) && node.node_id != 0){
		// Delete the data
		node.skip_save_on_destroy = true;
		array_delete(obj_master.cutscene_data, node.node_id, 1);

		// Find which one may be linked to it and unlink it
		with(obj_cutscene_node){
			if(linked_to == node.node_id){
				linked_to = noone	
			}
		}
		// Destroy the node
		instance_destroy(node);
		
	}
}

if(gui_mouse_hover_sprite(x,y,spr_trashcan)){
	image_index = 1;
}else{
	image_index = 0;	
}

if(!obj_master.cutscene_open){
	instance_destroy();	
}

