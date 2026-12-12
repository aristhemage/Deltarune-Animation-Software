// Remove this editor factory when its cutscene window is closed.
if (!instance_exists(owner)) {
	instance_destroy();
	exit;
}

//Debug, TODO: Transfer to real
if(keyboard_check_released(vk_space) && obj_master.debug){
	// Delete previous actors and checkpoints
	with(obj_actor) {instance_destroy();}
	with(obj_checkpoint) {instance_destroy();}
	
	// Create actors
	with(obj_actor_placer){
		instance_create_depth(x,y,depth,obj_actor,
		{
			actor_id,
			auto_animate_walk: auto_walk,
			auto_animate_walk_int: auto_walk,
			fade_in,
			fade_spd,
			sprite_index,
			sprite_down: spr_susie_walk_down, // TODO: Fix this hardcoding
			sprite_up: spr_susie_walk_up, 
			sprite_right: spr_susie_walk_right, 
			sprite_left: spr_susie_walk_left, 
		})	
		image_alpha = 0;
	}
	
	// Create checkpoints
	with(obj_checkpoint_placer){
		instance_create_depth(x,y,depth,obj_checkpoint,{checkpoint_id})
		image_alpha = 0;
	}
	
	// Cutscene editor to cutscence  TODO: Validate inputs
    cutscene_arr = [];
	for(var i = 0; i < array_length(obj_master.cutscene_data); i++){
		switch(obj_master.cutscene_data[i][CUT_DATA_TYPE.TYPE]){
			case ACTION.MOVE_ACTOR_DIRECT_CHECKPOINT:
				array_push(cutscene_arr, action_move_actor_direct_checkpoint(obj_master.cutscene_data[i][CUT_DATA_TYPE.DATA][0],obj_master.cutscene_data[i][CUT_DATA_TYPE.DATA][1],real(obj_master.cutscene_data[i][CUT_DATA_TYPE.DATA][2])))
			break;
		}
	}
	// Because im pushing here
	array_reverse(cutscene_arr);
	show_debug_message(cutscene_arr)
	with(obj_cutscene_master){
		start_cutscene(other.cutscene_arr);
	}	

}

if(keyboard_check_released(vk_escape) && obj_master.debug){
	// Delete previous actors and checkpoints
	with(obj_actor) {instance_destroy();}
	with(obj_checkpoint) {instance_destroy();}
	with(obj_actor_placer){image_alpha = 1}
	with(obj_checkpoint_placer){image_alpha = 1}
	with(obj_cutscene_master){cutscene_active = false}
}


