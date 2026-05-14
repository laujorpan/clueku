class_name BoardView
extends Control

@export var case_path := "res://data/cases/case_01_tutorial.json"

var _loader := LevelLoader.new()
var _rules := RulesEngine.new()
var level_data: Dictionary = {}

func _ready() -> void:
	level_data = _loader.load_case(case_path)

func validate_state(state: Dictionary) -> Dictionary:
	if level_data.is_empty():
		return {"ok": false, "code": MurdokuTypes.VALIDATION_INCOMPLETE}
	return _rules.validate_board(level_data, state)
