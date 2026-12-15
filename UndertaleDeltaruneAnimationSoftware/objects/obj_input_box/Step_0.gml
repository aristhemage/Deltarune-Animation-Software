if(!variable_instance_exists(id,"snap_to_gui")){
	snap_to_gui = false;	
}
if (!variable_instance_exists(id, "numbers_only")) {
    numbers_only = false;
	allow_special = false;
}




var pos = world_to_gui(x, y);
if(snap_to_gui){
	pos = [x,y]	
}

// Destroy if owner is gone
if (!instance_exists(owner)) {
    instance_destroy();
}else{
	follow_original_owner();
}

var _mouse_gui_x = device_mouse_x_to_gui(0);
var _mouse_gui_y = device_mouse_y_to_gui(0);

var text_x = pos[0] + text_offset;
draw_set_font(fnt_text);
line_height = max(1, string_height("A") * text_scale);
num_lines = max(1, floor(sprite_get_height(sprite_index) * image_yscale / line_height));
max_text_width = sprite_get_width(sprite_index) * image_xscale - text_offset * 2;
var multi_line = image_yscale > 5;
var display_input = input;
var input_layout;
if (multi_line) {
	input_layout = input_box_build_layout(input, max_text_width, text_scale);
	display_input = input_layout.text;
}

// Check mouse hover
var hovering = gui_mouse_hover_sprite(pos[0], pos[1], sprite_index);

// Mouse click
if (mouse_check_button_pressed(mb_left)) {
	
	// Dragging and highlighting stuff
    if (hovering) {
		// Dont move the camera when typing
		if(obj_camera_focus_dot.controllable){
			holding_camera_hostage = true;
			obj_camera_focus_dot.controllable = false;
		}
		// TODO: Fix bug where input box holds hostage too well and makes it so cutscene editor goes away but this does not
		if(owner.destroy_click_off){
			holding_gui_box_hostage = true;
			owner.destroy_click_off = false;
		}
        selected = true;
        dragging = true;

        var local_x = (_mouse_gui_x - text_x) / text_scale;

        cursor_pos = 1;
		if (multi_line) {
			var line_index = floor(max(0, _mouse_gui_y - pos[1]) / line_height);
			cursor_pos = input_box_cursor_at(input_layout, local_x, line_index);
		} else {
			
        for (var i = 1; i <= string_length(input); i++) {
            var char_width = string_width(string_copy(input, 1, i));

            if (local_x >= char_width) {
                cursor_pos = i + 1;
            }
        }
		}

        selection_start = cursor_pos;
        selection_end = cursor_pos;

        blink_timer = 0;
        vis = true;
    }
    else {
        if (selected) {
            selected = false;
			
			if(holding_camera_hostage){holding_camera_hostage = false; obj_camera_focus_dot.controllable = true;}
        }

        dragging = false;
    }
}

// Send data to owner
if (instance_exists(owner)) {
    if (input != previous_input) {
	    previous_input = input;
	    exit_comm();
	}
}
// Drag to select
if (dragging && mouse_check_button(mb_left)) {

    var local_x = (_mouse_gui_x - text_x) / text_scale;

    cursor_pos = 1;
	if (multi_line) {
		var line_index = floor(max(0, _mouse_gui_y - pos[1]) / line_height);
		cursor_pos = input_box_cursor_at(input_layout, local_x, line_index);
	} else {

    for (var i = 1; i <= string_length(input); i++) {
        if (local_x >= string_width(string_copy(input, 1, i))) {
            cursor_pos = i + 1;
        }
    }
	}

    selection_end = cursor_pos;
}

// Stop dragging
if (mouse_check_button_released(mb_left)) {
    dragging = false;
}
// Keyboard repeat
if (selected) {
    if (repeat_key != vk_nokey) {
		
        if (keyboard_check(repeat_key)) {
            repeat_timer++;
            if (repeat_timer >= repeat_delay) {
                if ((repeat_timer - repeat_delay) % repeat_interval == 0) {
					// LOOOOOONG custom function, middle click to see the beast.
                    handle_input_key(repeat_key);
                }
            }
        }
        else {
            repeat_key = vk_nokey;
            repeat_timer = 0;
        }
    }
}

// Change cursor
if (hovering) {
    hover = true;
    cursor_controller(cr_beam);
}
else {
    if (hover) {
        cursor_controller(cr_arrow, true);
        hover = false;
    }
}

/// Click on search results

if (variable_instance_exists(id, "draw_callback") && is_callable(draw_callback)) {
    if (mouse_check_button_pressed(mb_left)) { 
        var mx = device_mouse_x_to_gui(0);
        var my = device_mouse_y_to_gui(0);
		

			var box_count = array_length(result_boxes);
			var result_count = array_length(results);
			var count = min(box_count, result_count);
		

	            for (var i = 0; i < count; i++) {
				var bx = result_boxes[i][0];
				var by = result_boxes[i][1];

					// Check if the click is inside this result's hitbox
	                if (mx >= bx && mx <= bx + 180 &&
	                    my >= by && my <= by + 45) { 
					
						// Select the matching character
	                    input = results[i]; 
	                    previous_input = input; 
	                    exit_comm(); // Apply the selected character
						if(holding_gui_box_hostage){
							holding_gui_box_hostage = false;
							owner.destroy_click_off = true;
						}
	                    break; // Stop checking other results
				}
			}
		}
}else{
	if(holding_gui_box_hostage){
		holding_gui_box_hostage = false;
		owner.destroy_click_off = true;
	}
}


if(!selected){
		if(holding_gui_box_hostage){
		holding_gui_box_hostage = false;
		owner.destroy_click_off = true;
	}
}

if(variable_instance_exists(id,"special_action")){
	special_action();	
}



