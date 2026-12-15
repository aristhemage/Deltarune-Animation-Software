var pos = world_to_gui(x, y);
if(snap_to_gui){
	pos = [x,y]	
}

var text_x = pos[0] + text_offset;
var text_y = pos[1];

draw_set_font(fnt_text);
var multi_line = image_yscale > 5;
max_text_width = sprite_get_width(sprite_index) * image_xscale - text_offset * 2;
var display_input = input;
var input_layout;
if (multi_line) {
	input_layout = input_box_build_layout(input, max_text_width, text_scale);
	display_input = input_layout.text;
}
var line_height = max(1, string_height("A") * text_scale);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// Draw textbox
draw_sprite_ext(sprite_index, image_index, pos[0], pos[1], image_xscale, image_yscale, image_angle, image_blend, image_alpha);

// Draw selection highlight
if (selected && selection_start != selection_end) {

    var start_pos = min(selection_start, selection_end);
    var end_pos = max(selection_start, selection_end);
    draw_set_colour(c_blue);
	if (multi_line) {
		var selection_line = 0;
		for (var i = start_pos; i < end_pos; i++) {
			var ch = string_char_at(input, i);
			if (ch == "\n" || input_layout.cursor_line[i] != input_layout.cursor_line[i + 1]) continue;
			var char_width = string_width(ch) * text_scale;
			var selection_x = text_x + input_layout.cursor_x[i];
			selection_line = input_layout.cursor_line[i];
			draw_rectangle(selection_x, text_y + selection_line * line_height, selection_x + char_width, text_y + (selection_line + 1) * line_height, false);
		}
	} else {
		var before = string_copy(input, 1, start_pos - 1);
		var highlighted = string_copy(input, start_pos, end_pos - start_pos);
		var highlight_x = text_x + string_width(before) * text_scale;
		var highlight_w = string_width(highlighted) * text_scale;
		draw_rectangle(highlight_x, text_y, highlight_x + highlight_w, text_y + line_height, false);
	}
}

// Draw text
draw_set_colour(c_white);

draw_text_transformed(text_x, text_y, display_input, text_scale, text_scale, 0);

// Draw blinking cursor
if (selected) {

    blink_timer++;

    if (blink_timer >= 30) {
        blink_timer = 0;
        vis = !vis;
    }

    if (vis) {

		var cursor_line = 0;
		var cursor_x = text_x;
		var cursor_y = text_y;
		if (multi_line) {
			var cursor_index = clamp(cursor_pos, 1, input_layout.source_length + 1);
			cursor_line = input_layout.cursor_line[cursor_index];
			cursor_x += input_layout.cursor_x[cursor_index];
			cursor_y += cursor_line * line_height;
		} else {
			var before_cursor = string_copy(input, 1, cursor_pos - 1);
			cursor_x += string_width(before_cursor) * text_scale;
		}

        draw_set_colour(c_white);

        draw_line(cursor_x, cursor_y, cursor_x, cursor_y + line_height);
    }
}

// Extra things to draw, used in search query:
if(selected){
	if (variable_instance_exists(id, "draw_callback")) {
	    if (is_callable(draw_callback)) {
	        draw_callback();
	    }
	}
}

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);


