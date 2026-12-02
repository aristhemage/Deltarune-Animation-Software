function cursor_controller(type = cr_arrow, force = false){
	// Define the mouse_in variable if not defined
	if(!variable_instance_exists(id,"mouse_in")){
		mouse_in = false;	
	}
	if(force){
		window_set_cursor(type);
		return;
	}
	switch(type){
		case cr_handpoint:
		case cr_arrow:
			if(window_get_cursor() == cr_beam || window_get_cursor() == cr_none){
				return;	
			}
		break;
	}
	
	window_set_cursor(type);

}