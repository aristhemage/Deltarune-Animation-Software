if(!instance_exists(owner)){
	instance_destroy();	
}

if(gui_mouse_hover_sprite(x,y,spr_link)){
	image_index = 1;
	if(mouse_check_button_released(mb_left)){
		owner.linked_to = noone;
		owner.linking = true;	
		instance_destroy(owner.gui_box)
		owner.gui_box = -1;
	}
}else{
	image_index = 0;	
}