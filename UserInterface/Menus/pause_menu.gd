extends Control


@onready var resume_button: Button = $CenterContainer/PanelContainer/VBoxContainer/ResumeButton
@onready var title_button: Button = $CenterContainer/PanelContainer/VBoxContainer/TitleButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	hide()

	resume_button.pressed.connect(_on_resume_pressed)
	title_button.pressed.connect(_on_title_pressed)


func open_menu() -> void:
	show()
	get_tree().paused = true


func close_menu() -> void:
	get_tree().paused = false
	hide()


func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("pause"):
		close_menu()
		get_viewport().set_input_as_handled()


func _on_resume_pressed() -> void:
	close_menu()


func _on_title_pressed() -> void:
	close_menu()
	get_tree().change_scene_to_file(
		"res://UserInterface/Menus/title_screen.tscn"
	)
