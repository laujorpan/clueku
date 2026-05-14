class_name CharacterTray
extends HBoxContainer

signal character_selected(character_id: String)

func set_characters(characters: Array) -> void:
	for child in get_children():
		child.queue_free()
	for character in characters:
		var button := Button.new()
		var id := String(character.get("id", ""))
		button.text = String(character.get("name", id))
		button.pressed.connect(func() -> void:
			emit_signal("character_selected", id)
		)
		add_child(button)
