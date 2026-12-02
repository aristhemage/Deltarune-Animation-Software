// Persist node edits when the editor closes. A node removed from the graph
// must not recreate its array entry during instance destruction.
if (!skip_save_on_destroy) {
	obj_master.cutscene_data[node_id][CUT_DATA_TYPE._X] = x;
	obj_master.cutscene_data[node_id][CUT_DATA_TYPE._Y] = y;
	obj_master.cutscene_data[node_id][CUT_DATA_TYPE.TYPE] = type;
	obj_master.cutscene_data[node_id][CUT_DATA_TYPE.ID] = node_id;
	obj_master.cutscene_data[node_id][CUT_DATA_TYPE.DATA] = data;
}
