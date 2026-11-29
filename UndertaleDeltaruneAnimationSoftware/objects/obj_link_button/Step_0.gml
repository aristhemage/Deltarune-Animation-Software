if(!instance_exists(owner)){
	instance_destroy();	
}

if(gui_mouse_hover_sprite(x,y,spr_link)){
	image_index = 1;
	if(mouse_check_button_released(mb_left)){
		owner.linking = true;	
	}
}else{
	image_index = 0;	
}