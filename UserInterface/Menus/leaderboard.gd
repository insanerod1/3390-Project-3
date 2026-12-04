extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	var score = Global.score
	$LeftPanelContainer/HBoxContainer/RightPanelContainer/VBoxContainer/TopSpacerControl/VBoxContainer/ScoreLabel.text += str(score)
	await leaderboard_api()
	

func leaderboard_api() -> void:
	print("starting api test...")
	var row_scene: PackedScene = preload("res://UserInterface/Menus/leaderboard/player_row.tscn") 
	var builder = Leaderboard_Builder.new(
		$LeftPanelContainer/HBoxContainer/VBoxContainer/MarginContainer/VBoxContainer,
		row_scene
		)
	var test_controller = LeaderboardController.new($HTTPRequest)
	
	var json_text = await test_controller.get_json_response(
		"http://127.0.0.1:8080/leaderboard/"
	)
	var test_scores = UserScoreList.new()
	var success = false

	if not json_text.is_empty():
		success = test_controller.parse_user_scores(json_text, test_scores)

	builder.build_leaderboard(test_scores, success)

	#print("user scores: ")
	#print(test_scores.scores)
