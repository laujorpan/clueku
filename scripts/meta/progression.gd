class_name Progression
extends RefCounted

const SAVE_PATH := "user://progression.save"
const DEFAULT_UNLOCKED_CASES := ["case_01_tutorial"]

func load_progress() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {"unlocked_cases": DEFAULT_UNLOCKED_CASES.duplicate(), "completed_cases": []}
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if f == null:
		return {"unlocked_cases": DEFAULT_UNLOCKED_CASES.duplicate(), "completed_cases": []}
	var parsed = JSON.parse_string(f.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		return {"unlocked_cases": DEFAULT_UNLOCKED_CASES.duplicate(), "completed_cases": []}
	return parsed

func save_progress(data: Dictionary) -> void:
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f == null:
		push_error("Could not save progression")
		return
	f.store_string(JSON.stringify(data))

func complete_case(case_id: String, next_case_id: String = "") -> Dictionary:
	var progress := load_progress()
	var completed: Array = progress.get("completed_cases", [])
	if not completed.has(case_id):
		completed.append(case_id)
	progress["completed_cases"] = completed

	var unlocked: Array = progress.get("unlocked_cases", DEFAULT_UNLOCKED_CASES.duplicate())
	if not next_case_id.is_empty() and not unlocked.has(next_case_id):
		unlocked.append(next_case_id)
	progress["unlocked_cases"] = unlocked

	save_progress(progress)
	return progress
