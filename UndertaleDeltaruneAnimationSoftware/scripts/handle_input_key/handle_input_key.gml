// Build wrapped display text and map its cursor positions back to the stored input
// Girl I dont know I just work here. This multi line bs is too much for my brain
function input_box_build_layout(_text, _max_width, _text_scale) {
	draw_set_font(fnt_text);

	var text_length = string_length(_text);
	var display_text = "";
	
	// Maps each original input position to its position in the wrapped text.
	var cursor_x = array_create(text_length + 2, 0);
	var cursor_line = array_create(text_length + 2, 0);
	var line = 0;
	var line_width = 0;
	cursor_x[1] = 0;
	cursor_line[1] = 0;

	for (var i = 1; i <= text_length; i++) {
		var ch = string_char_at(_text, i);

		if (ch == "\n") {
			// Keep user entered newlines and start the next source position on a new line.
			// Not sure if i'll ever allow it, maybe? I'm thinking about it.
			display_text += "\n";
			line++;
			line_width = 0;
			cursor_x[i + 1] = 0;
			cursor_line[i + 1] = line;
			continue;
		}

		// Prefer moving a whole word to the next line when it fits there.
		var wrap_at_space = false;
		if (ch == " " && line_width > 0) {
			// Measure the upcoming word too, so a space can move the whole word down
			// instead of leaving it split across lines.
			var word_end = i + 1;
			while (word_end <= text_length) {
				var word_char = string_char_at(_text, word_end);
				if (word_char == " " || word_char == "\n") break;
				word_end++;
			}
			var next_word = string_copy(_text, i + 1, word_end - i - 1);
			var space_and_word_width = string_width(" " + next_word) * _text_scale;
			wrap_at_space = (line_width + space_and_word_width > _max_width);
		}

		if (wrap_at_space) {
			// The source space stays in _text, but is shown as a line break. Map the
			// cursor position after that space to the start of the next display line.
			display_text += "\n";
			line++;
			line_width = 0;
			cursor_x[i + 1] = 0;
			cursor_line[i + 1] = line;
			continue;
		}

		var char_width = string_width(ch) * _text_scale;
		if (line_width > 0 && line_width + char_width > _max_width) {
			// If a word itself is wider than the field, break before this character
			// so long unbroken strings can still wrap.
			display_text += "\n";
			line++;
			line_width = 0;
			cursor_x[i] = 0;
			cursor_line[i] = line;
		}

		display_text += ch;
		line_width += char_width;
		// Stores the cursor position for mouse placement, drawing, and selection.
		// I'm so burned out by this part of the project if it doesn't work im going to scream.
		cursor_x[i + 1] = line_width;
		cursor_line[i + 1] = line;
	}

	var line_count = line + 1;

	return { text: display_text, line_count: line_count, cursor_x: cursor_x,
		cursor_line: cursor_line, source_length: text_length };
}

// Convert a mouse position on a wrapped line back to the original thingy
function input_box_cursor_at(_layout, _local_x, _line_index) {
	var cursor = _layout.source_length + 1;
	for (var i = 1; i <= _layout.source_length + 1; i++) {
		if (_layout.cursor_line[i] == _line_index && _local_x >= _layout.cursor_x[i]) {
			cursor = i;
		}
	}
	return cursor;
}

function handle_input_key(key) {

	if (!selected) return;

	var ctrl = keyboard_check(vk_control);
	var shift = keyboard_check(vk_shift);
	var multi_line = image_yscale > 5;
	draw_set_font(fnt_text);
	var input_max_width = sprite_get_width(sprite_index) * image_xscale - text_offset * 2;
	var line_height = max(1, string_height("A") * text_scale);
	var max_lines = max(1, floor(sprite_get_height(sprite_index) * image_yscale / max(1, line_height)));

	var start_pos = min(selection_start, selection_end);
	var end_pos = max(selection_start, selection_end);

	var has_selection = start_pos != end_pos;

	// Select all
	if (ctrl && key == ord("A")) {
		selection_start = 1;
		selection_end = string_length(input) + 1;
		cursor_pos = selection_end;
		return;
	}

	// Copy
	if (ctrl && key == ord("C")) {
		if (has_selection) {
			clipboard_set_text(
				string_copy(input, start_pos, end_pos - start_pos)
			);
		}
		return;
	}

	// Cut
	if (ctrl && key == ord("X")) {
		if (has_selection) {

			clipboard_set_text(
				string_copy(input, start_pos, end_pos - start_pos)
			);

			input = string_delete(input, start_pos, end_pos - start_pos);

			cursor_pos = start_pos;
			selection_start = cursor_pos;
			selection_end = cursor_pos;
		}
		return;
	}

	// Paste
	if (ctrl && key == ord("V")) {

		var pasted = clipboard_get_text();

		var new_input = input;
		var insert_pos = cursor_pos;

		if (has_selection) {
			new_input = string_delete(new_input, start_pos, end_pos - start_pos);
			insert_pos = start_pos;
		}

		// Insert text while keeping it within the visible field height.
		var inserted = "";

		for (var i = 1; i <= string_length(pasted); i++) {

			var char = string_char_at(pasted, i);
			if (char == "\r") continue;

			if (numbers_only) {
				var is_digit = (ord(char) >= 48 && ord(char) <= 57);
				var is_decimal = (char == "." && string_pos(".", new_input + inserted) == 0);

				if (!is_digit && !is_decimal) continue;
			}

			var candidate = string_insert(
				inserted + char,
				new_input,
				insert_pos
			);

			if (multi_line) {
				// Use the big idiot up at the top of the file.
				var paste_layout = input_box_build_layout(candidate, input_max_width, text_scale);
				if (paste_layout.line_count > max_lines) break;
			} else if (string_width(candidate) * text_scale > input_max_width) {
				break;
			}

			inserted += char;
		}

		input = string_insert(inserted, new_input, insert_pos);

		cursor_pos = insert_pos + string_length(inserted);
		selection_start = cursor_pos;
		selection_end = cursor_pos;

		return;
	}

	// Backspace
	if (key == vk_backspace) {

		if (has_selection) {
			input = string_delete(input, start_pos, end_pos - start_pos);
			cursor_pos = start_pos;
		}
		else if (cursor_pos > 1) {
			input = string_delete(input, cursor_pos - 1, 1);
			cursor_pos--;
		}

		selection_start = cursor_pos;
		selection_end = cursor_pos;

		return;
	}

	// Delete
	if (key == vk_delete) {

		if (has_selection) {
			input = string_delete(input, start_pos, end_pos - start_pos);
			cursor_pos = start_pos;
		}
		else {
			input = string_delete(input, cursor_pos, 1);
		}

		selection_start = cursor_pos;
		selection_end = cursor_pos;

		return;
	}

	// Move cursor left
	if (key == vk_left) {

		if (!shift && has_selection) {
			cursor_pos = start_pos;
		}
		else {
			cursor_pos = max(1, cursor_pos - 1);
		}

		if (!shift) {
			selection_start = cursor_pos;
		}

		selection_end = cursor_pos;

		return;
	}

	// Move cursor right
	if (key == vk_right) {

		if (!shift && has_selection) {
			cursor_pos = end_pos;
		}
		else {
			cursor_pos = min(string_length(input) + 1, cursor_pos + 1);
		}

		if (!shift) {
			selection_start = cursor_pos;
		}

		selection_end = cursor_pos;

		return;
	}

	// Home
	if (key == vk_home) {
		cursor_pos = 1;

		if (!shift) {
			selection_start = cursor_pos;
		}

		selection_end = cursor_pos;

		return;
	}

	// End
	if (key == vk_end) {
		cursor_pos = string_length(input) + 1;

		if (!shift) {
			selection_start = cursor_pos;
		}

		selection_end = cursor_pos;

		return;
	}

	// Ignore modifier and special keys
	if (ctrl || key == vk_shift || key == vk_control || key == vk_alt) return;

	// Check for special keys
	var is_special_key = (key == 189 || key == 219 || key == 221);

	// Reject special keys if they aren't enabled
	if (is_special_key && !allow_special) return;

	// Only allow printable keys
	if (!is_special_key) {
		if (key < 32 || (key > 40 && key < 48) || (key > 57 && key < 65) || (key > 90 && key < 96) || key > 111) {
			return;
		}
	}

	// Type regular characters
	var char = keyboard_lastchar;

	if (string_length(char) == 1 && ord(char) >= 32) {

		// Only allow specific special characters
		if (is_special_key && char != "_" && char != "[" && char != "]") {
			return;
		}

		var new_input = input;
		var insert_pos = cursor_pos;

		if (has_selection) {
			new_input = string_delete(new_input, start_pos, end_pos - start_pos);
			insert_pos = start_pos;
		}

		// Numeric-only validation
		if (numbers_only) {
			var is_digit = (ord(char) >= 48 && ord(char) <= 57);
			var is_decimal = (char == "." && string_pos(".", new_input) == 0);

			if (!is_digit && !is_decimal) return;
		}

		// Check text width
		var candidate = string_insert(char, new_input, insert_pos);

		draw_set_font(fnt_text);

		var candidate_fits = false;
		if (multi_line) {
			// Use the big idiot up at the top of the file.
			var candidate_layout = input_box_build_layout(candidate, input_max_width, text_scale);
			candidate_fits = candidate_layout.line_count <= max_lines;
		} else {
			candidate_fits = string_width(candidate) * text_scale <= input_max_width;
		}

		if (candidate_fits) {

			input = candidate;

			cursor_pos = insert_pos + 1;
			selection_start = cursor_pos;
			selection_end = cursor_pos;
		}
	}
}
