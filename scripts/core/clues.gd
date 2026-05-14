class_name ClueEngine
extends RefCounted

func evaluate_clue(clue: Dictionary, state: Dictionary, level: Dictionary) -> bool:
	var clue_type := String(clue.get("type", ""))
	match clue_type:
		"character_in_room":
			return _character_in_room(clue, state, level)
		"character_not_in_room":
			return not _character_in_room(clue, state, level)
		"character_on_tag":
			return _character_on_tag(clue, state, level)
		"character_not_on_tag":
			return not _character_on_tag(clue, state, level)
		"characters_same_room":
			return _characters_same_room(clue, state, level)
		"characters_not_same_room":
			return not _characters_same_room(clue, state, level)
		_:
			return false

func _get_room_id_for_character(character_id: String, state: Dictionary, level: Dictionary) -> String:
	var pos: Dictionary = state.get(character_id, {})
	if pos.is_empty():
		return ""
	var cell := MurdokuTypes.get_cell(level, int(pos.get("r", -1)), int(pos.get("c", -1)))
	return String(cell.get("roomId", ""))

func _character_in_room(clue: Dictionary, state: Dictionary, level: Dictionary) -> bool:
	var character_id := String(clue.get("characterId", ""))
	var expected_room := String(clue.get("roomId", ""))
	return _get_room_id_for_character(character_id, state, level) == expected_room

func _character_on_tag(clue: Dictionary, state: Dictionary, level: Dictionary) -> bool:
	var character_id := String(clue.get("characterId", ""))
	var tag := String(clue.get("tag", ""))
	var pos: Dictionary = state.get(character_id, {})
	if pos.is_empty():
		return false
	var cell := MurdokuTypes.get_cell(level, int(pos.get("r", -1)), int(pos.get("c", -1)))
	if cell.is_empty():
		return false
	var tags: Array = cell.get("tags", [])
	return tags.has(tag)

func _characters_same_room(clue: Dictionary, state: Dictionary, level: Dictionary) -> bool:
	var a_id := String(clue.get("aId", ""))
	var b_id := String(clue.get("bId", ""))
	var a_room := _get_room_id_for_character(a_id, state, level)
	var b_room := _get_room_id_for_character(b_id, state, level)
	if a_room.is_empty() or b_room.is_empty():
		return false
	return a_room == b_room
