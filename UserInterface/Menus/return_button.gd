extends Button

func _on_pressed() -> void:
	Global.score = 0
	get_tree().change_scene_to_file(
        "res://UserInterface/Menus/title_screen.tscn"
	)
