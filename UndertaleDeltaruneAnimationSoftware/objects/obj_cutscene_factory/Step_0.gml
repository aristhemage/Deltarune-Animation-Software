//Debug, TODO: Transfer to real
if(keyboard_check_released(vk_space)){
	// Create actors
	with(obj_actor_placer){
		instance_create_depth(x,y,depth,obj_actor,
		{
			actor_id,
			auto_animate_walk: auto_walk,
			auto_animate_walk_int: auto_walk,
			fade_in: true, // TODO: Add user option
			fade_spd: 0.05,
			sprite_index,
			sprite_down: spr_susie_walk_down, // TODO: Fix this hardcoding
			sprite_up: spr_susie_walk_up, 
			sprite_right: spr_susie_walk_right, 
			sprite_left: spr_susie_walk_left, 
		})	
		instance_destroy();
	}
	
	// Create checkpoints
	with(obj_checkpoint_placer){
		instance_create_depth(x,y,depth,obj_checkpoint,{checkpoint_id})
		instance_destroy();
	}
	
	// Cutscene editor to cutscence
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


