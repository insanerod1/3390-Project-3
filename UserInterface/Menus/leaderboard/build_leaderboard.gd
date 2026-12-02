class_name Leaderboard_Builder
extends RefCounted

var rows_container: VBoxContainer
var player_row_scene: PackedScene

func _init(container: VBoxContainer, row_scene: PackedScene) -> void:
	rows_container = container
	player_row_scene = row_scene
	
func build_leaderboard(user_scores: UserScoreList, loaded: bool) -> void:
	var existing_row = rows_container.get_node_or_null("PlayerRow")
	
	for child in rows_container.get_children():
		#this is to keep the first Row
		if child == existing_row:
			continue
		
		rows_container.remove_child(child)
		child.queue_free()
	
	if not loaded:
		build_message("Leaderboard unavalailable")
		return
	
	for user_score in user_scores.scores:
		build_player_row(user_score)

func build_player_row(user_score: UserScore) -> void:
	var row = player_row_scene.instantiate()
	rows_container.add_child(row)
	row.set_user_score(user_score)

func build_message(message: String) -> void:
	var message_label = Label.new()
	message_label.text = message
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	rows_container.add_child(message_label)
