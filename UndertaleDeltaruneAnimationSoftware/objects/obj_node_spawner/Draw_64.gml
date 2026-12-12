// Define variables first
if(!variable_instance_exists(id,"menu_x")){
	// There must be at least one node at all times, the starting node, pull data from there
	menu_x = obj_cutscene_node.menu_x
	menu_y = obj_cutscene_node.menu_y
	menu_width = obj_cutscene_node.menu_width
	menu_height = obj_cutscene_node.menu_height
}
// Define clipping rectangle
gpu_set_scissor(
    menu_x,
    menu_y,
    menu_width,
    menu_height
);

// Draw object
draw_self();

// Disable clipping afterward
gpu_set_scissor(0, 0, surface_get_width(application_surface), surface_get_height(application_surface));

// Draw the info box
if(hover){
	draw_set_font(fnt_text);
	draw_set_colour(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_bottom)
	
	draw_sprite_ext(spr_action_box,0,x + 140,y , 8,2,0,c_white,1);	
	draw_text_transformed(x+100,y+25,name,0.5,0.5,0)
	
	draw_set_valign(fa_top)
	draw_text_transformed(x+100,y+25,desc,0.45,0.45,0)
	
}