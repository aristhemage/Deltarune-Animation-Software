
// Define clipping rectangle
gpu_set_scissor(
    menu_x,
    menu_y,
    menu_width,
    menu_height
);


// Linking
draw_set_colour(c_orange)
if(linking){
	draw_line_width(x+sprite_get_width(spr_action_box)/2,y+ sprite_get_height(spr_action_box)/2,window_mouse_get_x(),window_mouse_get_y(),4)	
}else{
	// Draw what is linked to
	if(linked_to != noone){
		var node = get_node_by_id(linked_to);
		if(node != noone){
			// Nerd math code to get to almost the next node but not quite, and draw an arrow
			var start_x = x + sprite_get_width(spr_action_box)/2;
			var start_y = y + sprite_get_height(spr_action_box)/2;

			var end_x = node.x + sprite_get_width(spr_action_box)/2;
			var end_y = node.y + sprite_get_height(spr_action_box)/2;

			// Direction from target back toward the source
			var dx = start_x - end_x;
			var dy = start_y - end_y;

			// Half-size of the target box
			var half_w = sprite_get_width(spr_action_box)/2;
			var half_h = sprite_get_height(spr_action_box)/2;

			// Calculate how far along the direction the border is
			var scale_x = (abs(dx) > 0) ? half_w / abs(dx) : infinity;
			var scale_y = (abs(dy) > 0) ? half_h / abs(dy) : infinity;
			var scale = min(scale_x, scale_y) * 1.2;

			// Find the border intersection
			var line_end_x = end_x + dx * scale;
			var line_end_y = end_y + dy * scale;

			draw_line_width(start_x, start_y, line_end_x, line_end_y, 4);
			draw_line_width(start_x, start_y, line_end_x, line_end_y, 4);

			// Arrowhead
			var angle = point_direction(start_x, start_y, line_end_x, line_end_y);
			var arrow_length = 10;
			var arrow_angle = 25;

			var left_x = line_end_x - lengthdir_x(arrow_length, angle - arrow_angle);
			var left_y = line_end_y - lengthdir_y(arrow_length, angle - arrow_angle);

			var right_x = line_end_x - lengthdir_x(arrow_length, angle + arrow_angle);
			var right_y = line_end_y - lengthdir_y(arrow_length, angle + arrow_angle);

			draw_line_width(line_end_x, line_end_y, left_x, left_y, 4);
			draw_line_width(line_end_x, line_end_y, right_x, right_y, 4);
		}
	}
}



// Draw object
draw_self();

// Disable clipping afterward
gpu_set_scissor(0, 0, surface_get_width(application_surface), surface_get_height(application_surface));




