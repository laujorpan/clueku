class_name RulesEngine
extends RefCounted

var _clue_engine := ClueEngine.new()

func validate_board(level: Dictionary, state: Dictionary) -> Dictionary:
	var characters: Array = level.get("characters", [])
	for character in characters:
		var id := String(character.get("id", ""))
		if not state.has(id):
			return {"ok": false, "code": MurdokuTypes.VALIDATION_INCOMPLETE}
		var pos: Dictionary = state.get(id, {})
		if pos.is_empty():
			return {"ok": false, "code": MurdokuTypes.VALIDATION_INCOMPLETE}

	var used_cells := {}
	var row_count := {}
	var col_count := {}
	var room_count := {}

	for character in characters:
		var id := String(character.get("id", ""))
		var pos: Dictionary = state[id]
		var r := int(pos.get("r", -1))
		var c := int(pos.get("c", -1))
		var key := MurdokuTypes.pos_key(r, c)

		if used_cells.has(key):
			return {"ok": false, "code": MurdokuTypes.VALIDATION_DUPLICATE_CELL}
		used_cells[key] = true

		var grid: Dictionary = level.get("grid", {})
		var rows := int(grid.get("rows", 0))
		var cols := int(grid.get("cols", 0))
		if r < 0 or c < 0 or r >= rows or c >= cols:
			return {"ok": false, "code": MurdokuTypes.VALIDATION_OUT_OF_BOUNDS}

		var cell := MurdokuTypes.get_cell(level, r, c)
		if cell.is_empty() or not bool(cell.get("walkable", false)):
			return {"ok": false, "code": MurdokuTypes.VALIDATION_BLOCKED_CELL}

		row_count[r] = int(row_count.get(r, 0)) + 1
		if int(row_count[r]) > 1:
			return {"ok": false, "code": MurdokuTypes.VALIDATION_ROW_CONFLICT}

		col_count[c] = int(col_count.get(c, 0)) + 1
		if int(col_count[c]) > 1:
			return {"ok": false, "code": MurdokuTypes.VALIDATION_COL_CONFLICT}

		var room_id := String(cell.get("roomId", ""))
		room_count[room_id] = int(room_count.get(room_id, 0)) + 1

	var rooms: Array = level.get("rooms", [])
	var corpse_room_id := String(level.get("corpseRoomId", ""))
	for room in rooms:
		var room_id := String(room.get("id", ""))
		var count := int(room_count.get(room_id, 0))
		if room_id == corpse_room_id:
			if count != 2:
				return {"ok": false, "code": MurdokuTypes.VALIDATION_ROOM_CAPACITY_CONFLICT}
		else:
			if count != 1:
				return {"ok": false, "code": MurdokuTypes.VALIDATION_ROOM_CAPACITY_CONFLICT}

	var victim_id := String(level.get("victimId", ""))
	var victim_pos: Dictionary = state.get(victim_id, {})
	var victim_cell := MurdokuTypes.get_cell(level, int(victim_pos.get("r", -1)), int(victim_pos.get("c", -1)))
	if String(victim_cell.get("roomId", "")) != corpse_room_id:
		return {"ok": false, "code": MurdokuTypes.VALIDATION_VICTIM_NOT_IN_CORPSE_ROOM}

	var clues: Array = level.get("clues", [])
	for clue in clues:
		if not _clue_engine.evaluate_clue(clue, state, level):
			return {
				"ok": false,
				"code": MurdokuTypes.VALIDATION_CLUE_FAILED,
				"failedClueId": String(clue.get("id", ""))
			}

	var in_corpse_room: Array = []
	for character in characters:
		var id := String(character.get("id", ""))
		var pos: Dictionary = state[id]
		var cell := MurdokuTypes.get_cell(level, int(pos.get("r", -1)), int(pos.get("c", -1)))
		if String(cell.get("roomId", "")) == corpse_room_id:
			in_corpse_room.append(id)

	var killers: Array = []
	for id in in_corpse_room:
		if id != victim_id:
			killers.append(id)

	if killers.size() != 1:
		return {"ok": false, "code": MurdokuTypes.VALIDATION_KILLER_NOT_UNIQUE}

	return {"ok": true, "code": MurdokuTypes.VALIDATION_VALID, "killerId": killers[0]}
