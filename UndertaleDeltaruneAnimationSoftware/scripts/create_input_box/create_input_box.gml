function create_input_box(_x, _y, _owner, _input, _exit_comm, _search_options = [], _special_action = undefined, _draw_callback = undefined, snap_to_gui = false, numbers_only = false ,allow_special = false) {
	var input_box = instance_create_depth(_x, _y, -1, obj_input_box, {
		owner: _owner,
		input: _input,
		snap_to_gui: snap_to_gui,
		numbers_only : numbers_only,
		allow_special : allow_special
	});

	input_box.results = [];
	input_box.result_boxes = [];
	input_box.search_options = _search_options;

	input_box.exit_comm = method(input_box, _exit_comm);

	if (_special_action != undefined) {
		input_box.special_action = method(input_box, _special_action);
	}

	if (_draw_callback != undefined) {
		input_box.draw_callback = method(input_box, _draw_callback);
	} else {
		input_box.draw_callback = method(input_box, function() {
			draw_list(id);
		});
	}

	return input_box;
}
