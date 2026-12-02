function wrap_text(_text, _max_width = 400){
	var words = string_split(_text, " ");
	var result = "";
	var current_line = "";

	for(var i = 0; i < array_length(words); i++){
		var next_line = current_line;

		if(current_line != ""){
			next_line += " ";
		}

		next_line += words[i];

		if(string_width(next_line) > _max_width && current_line != ""){
			result += current_line + "\n";
			current_line = words[i];
		}else{
			current_line = next_line;
		}
	}

	result += current_line;
	return result;
}