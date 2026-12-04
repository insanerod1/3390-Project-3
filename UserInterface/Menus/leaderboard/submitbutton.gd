extends Button


# Called when the node enters the scene tree for the first time.


func _on_pressed() -> void:

	var username: String = $"../LineEdit".text
	var player = UserScore.new(1233, username, Global.score)
	var controller = POST_controller.new(player, $"../../../../../../../HTTPRequest")
	if Global.score == 0:
		$"../Error".text = "cannot submit empty score"
		$".".hide()
		return
	
	
	var result = await controller.post_userscore("http://127.0.0.1:8080/leaderboard/addscore")
	if !result.is_empty():
		$"../Error".text = result
	
	$"../LineEdit".text = ""
	#api thing

	
	$".".hide()
