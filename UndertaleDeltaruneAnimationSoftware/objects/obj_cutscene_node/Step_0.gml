// Load data
if(!loaded){
	switch(type){
		case ACTION.START_NODE:
			sprite_index = spr_play;
			linked_to = obj_master.cutscene_data[node_id][CUT_DATA_TYPE.DATA][0];
		break;
		case ACTION.MOVE_ACTOR_DIRECT_CHECKPOINT:
			sprite_index = spr_move_actor_direct_checkpoint;
			actor_name = obj_master.cutscene_data[node_id][CUT_DATA_TYPE.DATA][0];	
			checkpoint_name = obj_master.cutscene_data[node_id][CUT_DATA_TYPE.DATA][1];	
			spd = obj_master.cutscene_data[node_id][CUT_DATA_TYPE.DATA][2];	
			linked_to = obj_master.cutscene_data[node_id][CUT_DATA_TYPE.DATA][3];	
		break;
		case ACTION.DISPLAY_TEXT:
			sprite_index = spr_create_dialouge
		break;
	}
	loaded = true;
}



if(!instance_exists(owner)){
	instance_destroy();	
}

// Within box of main Cutscene GUI
with(owner){
	if(gui_mouse_hover_sprite(_x,_y,spr_action_box)){
		other.hover = true;
	}else{
		other.hover = false;	
	}
}





// Hovering the big box and ready to be yeeted around
if(hover && mouse_check_button_pressed(mb_middle)){
	dragging = true;
	last_mouse_x = mouse_x;
	last_mouse_y = mouse_y;

	velocity_x = 0;
	velocity_y = 0;
}

if(dragging){
    if(mouse_check_button(mb_middle)){
		// Get the distance between then and now
		var dx = mouse_x - last_mouse_x;
		var dy = mouse_y - last_mouse_y;
		
		// Add it to x and y then add drag
		x += dx * drag_multiplier;
		y += dy * drag_multiplier;

		// Add some velocity for realism (It just looks good ok?)
		velocity_x = dx * drag_multiplier;
		velocity_y = dy * drag_multiplier;

		last_mouse_x = mouse_x;
		last_mouse_y = mouse_y;
	}else{
	    dragging = false;
	}
}else{
	
	// Add dat velocity (And friction)
	x += velocity_x;
	y += velocity_y;

	velocity_x *= frict;
	velocity_y *= frict;
	
	// Zero it out
	if(abs(velocity_x) < 0.1) velocity_x = 0;
	if(abs(velocity_y) < 0.1) velocity_y = 0;
}


// Selecting it
if(gui_mouse_hover_sprite(x,y,spr_action_box)){
	image_index = 1;	
	if(mouse_check_button_pressed(mb_left) || spawn_selected){
		dx_select = window_mouse_get_x() - x;
		dy_select = window_mouse_get_y() - y;
		selected = true;
		spawn_selected = false;
		obj_master.node_selected = id;
	}
}else{
	image_index = 0;	
}

if(selected){
	if(obj_master.node_selected == id){
		x = window_mouse_get_x()-dx_select;
		y = window_mouse_get_y()-dy_select;
	}
}

if(mouse_check_button_released(mb_left)){
	selected = false;	
	if(obj_master.node_selected == id){
		obj_master.node_selected = noone;	
	}
}


// Opening menu
if(gui_mouse_hover_sprite(x,y,spr_action_box)){
	if(mouse_check_button_released(mb_left) && double_tap_timer <= 0){
		double_tap_timer = 10;
	}

	if(double_tap_timer > 0 && !place_meeting(x,y,obj_cutscene_node)){
		if(mouse_check_button_pressed(mb_left)){
			if(instance_exists(gui_box)){ instance_destroy(gui_box); instance_destroy(obj_link_button); }
			gui_box = noone;
			if(type != ACTION.START_NODE){
				
				gui_box = create_guibox(spr_action_box,x+100,y+32,BOXTYPE.BACKGROUND,false,false,true,,-2000);
				gui_box.image_xscale = 4;
				gui_box.image_yscale = 6;
				
				link_box = instance_create_depth(x+270,y+330,-9999,obj_link_button,{image_xscale : 0.5, image_yscale :0.5, owner: id});
			}else{
				linked_to = noone
				linking = true;	
			}
			
			// Node options
			switch(type){
				case ACTION.MOVE_ACTOR_DIRECT_CHECKPOINT:
				
				// Actor name
				create_gui_text(x + 100, y + 32, "Actor name", -3000, 0.5, fa_left, , , gui_box, true);

				create_input_box( x + 100,y + 64,gui_box,actor_name,
				    function() {
				        var node = owner.owner;

				        if (!instance_exists(node)) return;

				        node.actor_name = input;
				        search_feature(search_options);
				    },
				    obj_master.current_actors,,,true
				);
				
				// Checkpoint Name
				create_gui_text(x + 100, y + 128, "Checkpoint name", -3000, 0.5, fa_left, , , gui_box, true);

				create_input_box( x + 100,y + 160,gui_box,checkpoint_name,
				    function() {
				        var node = owner.owner;

				        if (!instance_exists(node)) return;

				        node.checkpoint_name = input;
				        search_feature(search_options);
				    },
				    obj_master.current_checkpoints,,,true
				);
				
				// Speed
				create_gui_text(x + 100, y + 224, "Speed", -3000, 0.5, fa_left, , , gui_box, true);

				create_input_box( x + 100,y + 224+32,gui_box,spd,
				    function() {
				        var node = owner.owner;

				        if (!instance_exists(node)) return;

				        node.spd = input;
				    },
				    ,,,true,true
				);
				break;
				case ACTION.DISPLAY_TEXT:
					// Display Text
					gui_box.image_xscale = 6
					gui_box.image_yscale = 10;
					link_box.y = y
					link_box.x = x + 250
					create_gui_text(x + 70, y , "Display Text", -3000, 0.5, fa_left, , , gui_box, true);
					var input_box = create_input_box( x + 70,y + 45,gui_box,txt,
				    function() {
				        var node = owner.owner;

				        if (!instance_exists(node)) return;

				        node.txt = input;
				    },
				    ,,,true,,true
				);
				
				input_box.image_yscale = 25;
				input_box.image_xscale = 11;
				break;
			}
		}
	}
}
double_tap_timer--;

// Linking
if(linking){
	
	// If let go of mouse, check if its a node user is clicking on, if so, make sure its not self or
	// Starting node (Always 0), if its the starting node, always be linking until right click or link.
	if(mouse_check_button_released(mb_right)) linking = false;
	
	if(mouse_check_button_released(mb_left)){
		var other_node = instance_place(window_mouse_get_x(),window_mouse_get_y(),obj_cutscene_node)
		if(other_node != noone){
			if(other_node != id && other_node.node_id != 0){
				linked_to = other_node.node_id;	
			}
		}
		if(type != ACTION.START_NODE) {linking = false;}else{
			if(other_node != noone){
				if(linked_to = other_node.node_id){
					linking = false;	
				}
			}
			
		}
	}
}
// Save to data
switch(type){
	case ACTION.MOVE_ACTOR_DIRECT_CHECKPOINT:
		data = [actor_name,checkpoint_name,spd,linked_to]
	break;
}



