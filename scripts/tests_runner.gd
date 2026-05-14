class_name TestsRunner
extends RefCounted

var _loader := LevelLoader.new()
var _rules := RulesEngine.new()

func run_all() -> Dictionary:
	var results: Array = []
	results.append(_test_tutorial_valid())
	results.append(_test_duplicate_cell())
	results.append(_test_row_conflict())
	results.append(_test_clue_fail())
	results.append(_test_victim_not_in_corpse_room())

	var passed := true
	for item in results:
		if not bool(item.get("ok", false)):
			passed = false

	return {"ok": passed, "results": results}

func _tutorial_level() -> Dictionary:
	return _loader.load_case("res://data/cases/case_01_tutorial.json")

func _valid_state() -> Dictionary:
	return {
		"ana": {"r": 0, "c": 0},
		"bruno": {"r": 0, "c": 2},
		"clara": {"r": 1, "c": 1},
		"diego": {"r": 2, "c": 3}
	}

func _assert_equal(name: String, actual, expected) -> Dictionary:
	var ok := actual == expected
	return {
		"name": name,
		"ok": ok,
		"actual": actual,
		"expected": expected
	}

func _test_tutorial_valid() -> Dictionary:
	var level := _tutorial_level()
	var result := _rules.validate_board(level, _valid_state())
	return _assert_equal("tutorial_valid_code", result.get("code", ""), MurdokuTypes.VALIDATION_VALID)

func _test_duplicate_cell() -> Dictionary:
	var level := _tutorial_level()
	var state := _valid_state()
	state["diego"] = {"r": 1, "c": 1}
	var result := _rules.validate_board(level, state)
	return _assert_equal("duplicate_cell", result.get("code", ""), MurdokuTypes.VALIDATION_DUPLICATE_CELL)

func _test_row_conflict() -> Dictionary:
	var level := _tutorial_level()
	var state := _valid_state()
	state["diego"] = {"r": 0, "c": 3}
	var result := _rules.validate_board(level, state)
	return _assert_equal("row_conflict", result.get("code", ""), MurdokuTypes.VALIDATION_ROW_CONFLICT)

func _test_clue_fail() -> Dictionary:
	var level := _tutorial_level()
	var state := _valid_state()
	state["bruno"] = {"r": 2, "c": 3}
	state["diego"] = {"r": 0, "c": 2}
	var result := _rules.validate_board(level, state)
	return _assert_equal("clue_fail", result.get("code", ""), MurdokuTypes.VALIDATION_CLUE_FAILED)

func _test_victim_not_in_corpse_room() -> Dictionary:
	var level := _tutorial_level()
	var state := _valid_state()
	state["clara"] = {"r": 0, "c": 0}
	state["ana"] = {"r": 1, "c": 1}
	var result := _rules.validate_board(level, state)
	return _assert_equal("victim_not_in_corpse_room", result.get("code", ""), MurdokuTypes.VALIDATION_VICTIM_NOT_IN_CORPSE_ROOM)
