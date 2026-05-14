class_name LevelLoader
extends RefCounted

func load_case(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		push_error("Case file not found: %s" % path)
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("Failed to open case file: %s" % path)
		return {}
	var raw := file.get_as_text()
	var parsed = JSON.parse_string(raw)
	if typeof(parsed) != TYPE_DICTIONARY:
		push_error("Case JSON is not a dictionary: %s" % path)
		return {}
	return parsed
