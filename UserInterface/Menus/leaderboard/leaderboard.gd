extends Control

var user_scores: UserScoreList = UserScoreList.new()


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
	
	var test_scores = UserScoreList.new()
	
	var success = test_controller.parse_user_scores(
		json_text,
		test_scores
	)
	
	if not success:
		print("could not parse")
		return
	
	print("user scores: ")
	print(test_scores.scores)
