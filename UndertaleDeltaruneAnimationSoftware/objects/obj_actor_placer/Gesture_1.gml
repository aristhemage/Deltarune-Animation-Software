if (box == noone || box == -1) {
	obj_camera_focus_dot.zoom = 1;

	var pos = world_to_gui(x, y);
	box = create_guibox(spr_action_box, pos[0] + 96, pos[1] - 64, BOXTYPE.BACKGROUND, false, false, true);
	box.image_xscale = 4;
	box.image_yscale = 8.5;

	var text_offset = 96 / 1.8;

	// Actor Name
	create_gui_text(x + 35, y - 30, "Actor Name", -99, 0.5, fa_left, , , box);

	create_input_box(x + 34, y - 20, box, actor_id, function() {
		var actor = find_original_owner(id);

		/* Wipe entire list. I know kinda bad but it repopulates by all the actors. I assume this
		   Won't be a real issue unless there are thousands of actors
		*/
		obj_master.current_actors = [];

		if (instance_exists(actor)) actor.actor_id = input;
	});

	// Autowalk
	create_gui_text(x + 35, y, "Autowalk", -99, 0.5, fa_left, , , box);

	exit_comm = function exit_command_2() {
		var actor = find_original_owner(id);
		if (instance_exists(actor)) actor.auto_walk = checked;
	};

	create_gui_checkbox(x + 70, y + 5, auto_walk, -99, 2, box, exit_command_2);

	// Character
	create_gui_text(x + 35, y + 15, "Character", -99, 0.5, fa_left, , , box);

	create_input_box(x + 34, y + 28, box, character_selected, function() {
		var actor = find_original_owner(id);
		if (!instance_exists(actor)) return;

		actor.character_selected = input;

		search_feature(search_options);

		var valid_actions = [];
		var actions = obj_master.animation_actions;
		var sprites = scr_get_character_sprites(string_lower(input));

		for (var i = 0; i < array_length(actions); i++) {
			var action = actions[i];
			if (sprites[$ action] != -1) array_push(valid_actions, action);
		}

		if (variable_instance_exists(actor, "sprite_box_ref") && instance_exists(actor.sprite_box_ref)) {
			actor.sprite_box_ref.search_options = valid_actions;
			actor.sprite_box_ref.results = [];
			actor.sprite_box_ref.result_boxes = [];
			actor.sprite_box_ref.input = actor.sprite_selected;
		}
	}, obj_master.list_chars);

	// Starting Sprite
	create_gui_text(x + 30, y + 45, "Starting Sprite", -19, 0.5, fa_left, , , box);

	sprite_box_ref = create_input_box(x + 34, y + 60, box, sprite_selected, function() {
		var actor = find_original_owner(id);
		if (!instance_exists(actor)) return;

		actor.sprite_selected = input;

		search_feature(search_options);
	}, [], function() {
		var actor = find_original_owner(id);
		if (!instance_exists(actor)) return;

		var sprite_name = "spr_" + string_lower(actor.character_selected) + "_" + string_lower(input);
		var sprite_id = asset_get_index(sprite_name);

		if (sprite_id != -1) actor.sprite_index = sprite_id;
	});

	// Fade In
	create_gui_text(x + 40, y + 79, "Fade in", -19, 0.5, fa_left, , , box);

	exit_comm = function exit_command_3() {
		var actor = find_original_owner(id);
		if (instance_exists(actor)) actor.fade_in = checked;
	};

	create_gui_checkbox(x + 70, y + 84, fade_in, -99, 2, box, exit_command_3);

	// Fade Speed
	create_gui_text(x + text_offset, y + 96, "Fade Speed", -19, 0.5, fa_center, , , box);

	create_input_box(x + 34, y + 110, box, fade_spd * 100,
		function() {
			var actor = find_original_owner(id);
			if (!instance_exists(actor)) return;

			if (input == "") return;

			actor.fade_spd = real(input) / 100;
		},
		[], undefined, undefined, false, true
	);
}