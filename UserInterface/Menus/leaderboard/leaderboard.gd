extends Control

var user_scores: leaderboard_scores = leaderboard_scores.new()


# Called when the node enters the scene tree for the first time.
func _ready():
	await test_api()




func test_api() -> void:
	print("starting api test...")
	
	var test_controller = LeaderboardController.new($HTTPRequest)
	
	var json_text = await test_controller.get_json_response(
		"http://127.0.0.1:8080/leaderboard/"
	)
	
	if json_text.is_empty():
		print("no response")
		return
	
	print("Received raw Json: ")
	print(json_text)
