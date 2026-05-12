# Basic shared constants and lightweight helpers for Murdoku data.
class_name MurdokuTypes
extends RefCounted

const TAG_NEAR_WINDOW := "near_window"
const TAG_NEAR_DOOR := "near_door"
const TAG_NEAR_PLANT := "near_plant"
const TAG_NEAR_DESK := "near_desk"

const SUPPORTED_TAGS := [
	TAG_NEAR_WINDOW,
	TAG_NEAR_DOOR,
	TAG_NEAR_PLANT,
	TAG_NEAR_DESK,
]

const VALIDATION_VALID := "VALID"
const VALIDATION_INCOMPLETE := "INCOMPLETE"
const VALIDATION_DUPLICATE_CELL := "DUPLICATE_CELL"
const VALIDATION_OUT_OF_BOUNDS := "OUT_OF_BOUNDS"
const VALIDATION_BLOCKED_CELL := "BLOCKED_CELL"
const VALIDATION_ROW_CONFLICT := "ROW_CONFLICT"
const VALIDATION_COL_CONFLICT := "COL_CONFLICT"
const VALIDATION_ROOM_CAPACITY_CONFLICT := "ROOM_CAPACITY_CONFLICT"
const VALIDATION_VICTIM_NOT_IN_CORPSE_ROOM := "VICTIM_NOT_IN_CORPSE_ROOM"
const VALIDATION_KILLER_NOT_UNIQUE := "KILLER_NOT_UNIQUE"
const VALIDATION_CLUE_FAILED := "CLUE_FAILED"

static func pos_key(r: int, c: int) -> String:
	return "%d,%d" % [r, c]

static func get_cell(level: Dictionary, r: int, c: int) -> Dictionary:
	var grid: Dictionary = level.get("grid", {})
	var cells: Dictionary = grid.get("cells", {})
	return cells.get(pos_key(r, c), {})
