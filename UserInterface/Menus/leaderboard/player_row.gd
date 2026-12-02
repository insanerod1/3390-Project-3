extends HBoxContainer


# Called when the node enters the scene tree for the first time.
func set_user_score(user_score: UserScore) -> void:
		$Rank.text = str(user_score.id)
		$Username.text = user_score.username
		$Score.text = str(user_score.score)
