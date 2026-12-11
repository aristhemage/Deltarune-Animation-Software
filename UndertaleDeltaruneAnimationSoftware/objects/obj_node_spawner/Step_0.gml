if(abs(y-y_dest) < 0.1){
	in = true;
}

if(!retract){
	if(!in){
		y = lerp(y,y_dest,0.3);
	}else{
		if(gui_mouse_hover_sprite(x,y,spr_action_box)){
			image_index = 1;	
			hover = true;
		}else{
			image_index = 0;	
			hover = false;
		}
	}
}else{
	y = lerp(y,ystart-70,0.3);
	
	if(y <= ystart-60){
		instance_destroy();
	}
}
if(!instance_exists(owner)){
	instance_destroy();	
}

if(hover && mouse_check_button_pressed(mb_left)){
	var node = create_cutscene_node(window_mouse_get_x()-32,window_mouse_get_y()-32,type,array_length(obj_master.cutscene_data),data,true,true,canvas_owner)	
	obj_master.node_selected = node;
}
