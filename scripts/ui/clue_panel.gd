class_name CluePanel
extends VBoxContainer

func set_clues(clues: Array) -> void:
	for child in get_children():
		child.queue_free()
	for clue in clues:
		var label := Label.new()
		label.text = "• %s" % String(clue.get("text", ""))
		add_child(label)
